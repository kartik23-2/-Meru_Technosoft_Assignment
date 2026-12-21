import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_constants.dart';
import '../../core/di/providers.dart';
import '../../domain/entities/app_failure.dart';
import '../../domain/entities/contact.dart';

/// UI control state for the Contacts List screen (search, sort, pagination,
/// initial load & error flags). Actual contact rows always come from Drift.
class ContactsListUiState {
  const ContactsListUiState({
    this.searchQuery = '',
    this.sortOption = ContactSortOption.defaultOrder,
    this.isInitialLoading = true,
    this.isRefreshing = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.isSearchingRemote = false,
    this.initialError,
    this.paginationError,
    this.refreshError,
  });

  final String searchQuery;
  final ContactSortOption sortOption;
  final bool isInitialLoading;
  final bool isRefreshing;
  final bool isLoadingMore;
  final bool hasMore;
  final bool isSearchingRemote;
  final String? initialError;
  final String? paginationError;
  final String? refreshError;

  ContactsListUiState copyWith({
    String? searchQuery,
    ContactSortOption? sortOption,
    bool? isInitialLoading,
    bool? isRefreshing,
    bool? isLoadingMore,
    bool? hasMore,
    bool? isSearchingRemote,
    String? initialError,
    bool clearInitialError = false,
    String? paginationError,
    bool clearPaginationError = false,
    String? refreshError,
    bool clearRefreshError = false,
  }) {
    return ContactsListUiState(
      searchQuery: searchQuery ?? this.searchQuery,
      sortOption: sortOption ?? this.sortOption,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      isSearchingRemote: isSearchingRemote ?? this.isSearchingRemote,
      initialError:
          clearInitialError ? null : (initialError ?? this.initialError),
      paginationError:
          clearPaginationError ? null : (paginationError ?? this.paginationError),
      refreshError:
          clearRefreshError ? null : (refreshError ?? this.refreshError),
    );
  }
}

final contactsListControllerProvider =
    NotifierProvider<ContactsListController, ContactsListUiState>(
  ContactsListController.new,
);

/// Local-as-truth reactive stream of contacts matching the active query/sort.
final contactsStreamProvider = StreamProvider<List<Contact>>((ref) {
  final listState = ref.watch(
    contactsListControllerProvider.select(
      (s) => (s.searchQuery, s.sortOption),
    ),
  );
  return ref.watch(watchContactsUseCaseProvider)(
    query: listState.$1,
    sort: listState.$2,
  );
});

class ContactsListController extends Notifier<ContactsListUiState> {
  Timer? _debounceTimer;
  int _searchRequestId = 0;
  bool _initialized = false;

  @override
  ContactsListUiState build() {
    ref.onDispose(() {
      _debounceTimer?.cancel();
    });

    if (!_initialized) {
      _initialized = true;
      Future.microtask(_bootstrap);
    }

    return const ContactsListUiState();
  }

  Future<void> _bootstrap() async {
    if (!ref.mounted) return;
    try {
      final meta = await ref.read(getPaginationMetaUseCaseProvider)();
      if (!ref.mounted) return;

      final hasCachedPages = meta.totalRemoteCount > 0 || meta.lastSyncedSkip > 0;
      if (hasCachedPages) {
        state = state.copyWith(
          isInitialLoading: false,
          hasMore: meta.hasMore,
          clearInitialError: true,
        );
        // Best-effort silent refresh in background while showing cached rows.
        unawaited(_refreshSilently());
      } else {
        await refresh(isInitial: true);
      }
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isInitialLoading: false,
        initialError: 'Unable to load contacts.',
      );
    }
  }

  Future<void> _refreshSilently() async {
    try {
      final meta = await ref.read(refreshContactsUseCaseProvider)();
      if (!ref.mounted) return;
      state = state.copyWith(
        hasMore: meta.hasMore,
        clearInitialError: true,
      );
    } on AppFailure {
      // Cached rows remain visible offline without interrupting the user.
    }
  }

  /// Pull-to-refresh or retry initial load for page 1.
  Future<void> refresh({bool isInitial = false}) async {
    if (!ref.mounted) return;
    if (state.isRefreshing) return;

    state = state.copyWith(
      isInitialLoading: isInitial,
      isRefreshing: !isInitial,
      clearInitialError: true,
      clearPaginationError: true,
      clearRefreshError: true,
    );

    try {
      final meta = await ref.read(refreshContactsUseCaseProvider)();
      if (!ref.mounted) return;
      state = state.copyWith(
        isInitialLoading: false,
        isRefreshing: false,
        hasMore: meta.hasMore,
        clearInitialError: true,
        clearRefreshError: true,
      );
    } on AppFailure catch (failure) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isInitialLoading: false,
        isRefreshing: false,
        initialError: isInitial ? failure.message : null,
        refreshError: isInitial ? null : failure.message,
      );
    } catch (_) {
      if (!ref.mounted) return;
      const msg = 'Could not refresh contacts. Please try again.';
      state = state.copyWith(
        isInitialLoading: false,
        isRefreshing: false,
        initialError: isInitial ? msg : null,
        refreshError: isInitial ? null : msg,
      );
    }
  }

  /// Loads the next paginated slice and merges it into local SQLite.
  Future<void> loadNextPage() async {
    if (!ref.mounted) return;
    if (state.searchQuery.trim().isNotEmpty) return;
    if (state.isLoadingMore || state.isRefreshing || state.isInitialLoading) {
      return;
    }
    if (!state.hasMore) return;

    state = state.copyWith(
      isLoadingMore: true,
      clearPaginationError: true,
    );

    try {
      final meta = await ref.read(loadNextPageUseCaseProvider)();
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoadingMore: false,
        hasMore: meta.hasMore,
        clearPaginationError: true,
      );
    } on AppFailure catch (failure) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoadingMore: false,
        paginationError: failure.message,
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoadingMore: false,
        paginationError: 'Failed to load more contacts.',
      );
    }
  }

  /// Debounces search input (350ms), immediately triggers local DB filtering
  /// once settled, and sends a cancellable remote search with generation ID.
  void onSearchChanged(String rawQuery) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(AppConstants.searchDebounceDuration, () {
      if (!ref.mounted) return;
      final normalized = rawQuery.trim();
      final requestId = ++_searchRequestId;

      state = state.copyWith(
        searchQuery: normalized,
        isSearchingRemote: normalized.isNotEmpty,
        clearPaginationError: true,
      );

      unawaited(_runRemoteSearch(normalized, requestId: requestId));
    });
  }

  void clearSearch() {
    _debounceTimer?.cancel();
    final requestId = ++_searchRequestId;
    state = state.copyWith(
      searchQuery: '',
      isSearchingRemote: false,
      clearPaginationError: true,
    );
    unawaited(
      ref.read(searchContactsRemoteUseCaseProvider)('', requestId: requestId),
    );
  }

  Future<void> _runRemoteSearch(
    String query, {
    required int requestId,
  }) async {
    try {
      await ref
          .read(searchContactsRemoteUseCaseProvider)(query, requestId: requestId);
    } finally {
      if (ref.mounted && requestId == _searchRequestId) {
        state = state.copyWith(isSearchingRemote: false);
      }
    }
  }

  void setSortOption(ContactSortOption option) {
    state = state.copyWith(sortOption: option);
  }

  void clearRefreshError() {
    if (state.refreshError != null) {
      state = state.copyWith(clearRefreshError: true);
    }
  }

  Future<void> deleteContact(String localId) {
    return ref.read(deleteContactUseCaseProvider)(localId);
  }

  Future<void> retryFailedSync() {
    return ref.read(retryFailedSyncUseCaseProvider)();
  }
}
