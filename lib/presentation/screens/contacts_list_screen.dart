import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../domain/entities/contact.dart';
import '../../domain/entities/sync_operation.dart';
import '../providers/contacts_list_controller.dart';
import '../providers/sync_status_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/contact_list_tile.dart';
import '../widgets/delete_contact_dialog.dart';
import '../widgets/state_views.dart';
import '../widgets/sync_banner.dart';

class ContactsListScreen extends ConsumerStatefulWidget {
  const ContactsListScreen({super.key});

  @override
  ConsumerState<ContactsListScreen> createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends ConsumerState<ContactsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >=
        position.maxScrollExtent - AppConstants.paginationScrollThreshold) {
      ref.read(contactsListControllerProvider.notifier).loadNextPage();
    }
  }

  Future<void> _confirmAndDelete(Contact contact) async {
    final confirmed = await showDeleteContactDialog(
      context,
      contactName: contact.fullName,
    );
    if (!confirmed || !mounted) return;

    await ref
        .read(contactsListControllerProvider.notifier)
        .deleteContact(contact.localId);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted “${contact.fullName}”'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final listState = ref.watch(contactsListControllerProvider);
    final contactsAsync = ref.watch(contactsStreamProvider);
    final syncSummary =
        ref.watch(syncSummaryProvider).value ?? const SyncSummary();
    final themeMode = ref.watch(themeModeProvider);

    ref.listen<String?>(
      contactsListControllerProvider.select((s) => s.refreshError),
      (previous, next) {
        if (next != null && next != previous && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(next)),
          );
          ref.read(contactsListControllerProvider.notifier).clearRefreshError();
        }
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
        actions: [
          PopupMenuButton<ContactSortOption>(
            tooltip: 'Sort contacts',
            icon: const Icon(Icons.sort),
            initialValue: listState.sortOption,
            onSelected: (option) {
              ref
                  .read(contactsListControllerProvider.notifier)
                  .setSortOption(option);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: ContactSortOption.defaultOrder,
                child: Text('Default order'),
              ),
              PopupMenuItem(
                value: ContactSortOption.nameAsc,
                child: Text('Name (A–Z)'),
              ),
              PopupMenuItem(
                value: ContactSortOption.cityAsc,
                child: Text('City (A–Z)'),
              ),
            ],
          ),
          IconButton(
            tooltip: themeMode == ThemeMode.dark
                ? 'Switch to light theme'
                : 'Switch to dark theme',
            icon: Icon(
              themeMode == ThemeMode.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            onPressed: () {
              ref.read(themeModeProvider.notifier).toggleLightDark();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            SyncBanner(
              summary: syncSummary,
              onRetryPressed: () {
                ref
                    .read(contactsListControllerProvider.notifier)
                    .retryFailedSync();
              },
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
              child: TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search by name or email…',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: listState.isSearchingRemote
                      ? const Padding(
                          padding: EdgeInsets.all(14),
                          child: SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : (_searchController.text.isNotEmpty
                          ? IconButton(
                              tooltip: 'Clear search',
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                _searchController.clear();
                                ref
                                    .read(contactsListControllerProvider.notifier)
                                    .clearSearch();
                                setState(() {});
                              },
                            )
                          : null),
                ),
                onChanged: (value) {
                  setState(() {});
                  ref
                      .read(contactsListControllerProvider.notifier)
                      .onSearchChanged(value);
                },
              ),
            ),
            Expanded(
              child: contactsAsync.when(
                loading: () => const ContactsLoadingView(),
                error: (error, _) => FullScreenMessageState(
                  icon: Icons.storage_outlined,
                  title: 'Could not read local contacts',
                  subtitle: 'Please retry loading your saved contacts.',
                  actionLabel: 'Retry',
                  onAction: () => ref
                      .read(contactsListControllerProvider.notifier)
                      .refresh(isInitial: true),
                ),
                data: (contacts) => _buildBody(
                  contacts: contacts,
                  listState: listState,
                  syncSummary: syncSummary,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.createContact),
        icon: const Icon(Icons.person_add_outlined),
        label: const Text('Add'),
      ),
    );
  }

  Widget _buildBody({
    required List<Contact> contacts,
    required ContactsListUiState listState,
    required SyncSummary syncSummary,
  }) {
    final isSearching = listState.searchQuery.isNotEmpty;

    if (contacts.isEmpty && listState.isInitialLoading && !isSearching) {
      return const ContactsLoadingView();
    }

    if (contacts.isEmpty && isSearching) {
      return FullScreenMessageState(
        icon: Icons.search_off_outlined,
        title: 'No matching contacts',
        subtitle: syncSummary.isOnline
            ? 'No contacts matched “${listState.searchQuery}”.'
            : 'Offline search checked saved contacts and found no matches.',
        actionLabel: 'Clear search',
        onAction: () {
          _searchController.clear();
          ref.read(contactsListControllerProvider.notifier).clearSearch();
          setState(() {});
        },
      );
    }

    if (contacts.isEmpty && listState.initialError != null) {
      final isOffline = !syncSummary.isOnline;
      return FullScreenMessageState(
        icon: isOffline ? Icons.cloud_off_outlined : Icons.error_outline,
        title: isOffline ? 'You’re offline' : 'Couldn’t load contacts',
        subtitle: isOffline
            ? 'No saved contacts are available yet. Connect to the internet and retry.'
            : listState.initialError!,
        actionLabel: 'Retry',
        onAction: () => ref
            .read(contactsListControllerProvider.notifier)
            .refresh(isInitial: true),
      );
    }

    if (contacts.isEmpty) {
      return FullScreenMessageState(
        icon: Icons.contacts_outlined,
        title: 'No contacts yet',
        subtitle: 'Pull down to refresh or tap Add to create your first contact.',
        actionLabel: 'Refresh',
        onAction: () => ref
            .read(contactsListControllerProvider.notifier)
            .refresh(isInitial: true),
      );
    }

    final showFooter = !isSearching;

    return RefreshIndicator(
      onRefresh: () => ref.read(contactsListControllerProvider.notifier).refresh(),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 4, bottom: 96),
        itemCount: contacts.length + (showFooter ? 1 : 0),
        itemBuilder: (context, index) {
          if (showFooter && index == contacts.length) {
            return PaginationFooter(
              isLoading: listState.isLoadingMore,
              errorMessage: listState.paginationError,
              hasMore: listState.hasMore,
              onRetry: () => ref
                  .read(contactsListControllerProvider.notifier)
                  .loadNextPage(),
            );
          }

          final contact = contacts[index];
          return ContactListTile(
            key: ValueKey(contact.localId),
            contact: contact,
            onTap: () => context.push(AppRoutes.contactDetail(contact.localId)),
            onDeletePressed: () => _confirmAndDelete(contact),
          );
        },
      ),
    );
  }
}
