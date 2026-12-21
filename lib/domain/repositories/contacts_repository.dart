import '../entities/contact.dart';
import '../entities/paginated_result.dart';
import '../entities/sync_operation.dart';

/// Abstract contract for the offline-first Contacts repository.
///
/// The UI always observes streams backed by local storage. Network operations
/// reconcile into local storage and never bypass it.
abstract interface class ContactsRepository {
  /// Reactive stream of non-deleted contacts from the local database.
  Stream<List<Contact>> watchContacts({
    String query = '',
    ContactSortOption sort = ContactSortOption.defaultOrder,
  });

  /// Reactive stream for a single contact by [localId].
  Stream<Contact?> watchContactById(String localId);

  /// Reactive aggregate snapshot of connectivity and sync queue state.
  Stream<SyncSummary> watchSyncSummary();

  /// Returns cached pagination metadata from local storage.
  Future<PaginationMeta> getPaginationMeta();

  /// Fetches page 1 from the remote API and merges into local storage without
  /// overwriting contacts that have pending/failed local mutations or deletes.
  /// Returns the updated [PaginationMeta].
  Future<PaginationMeta> refreshContacts();

  /// Fetches the next page using cached `skip`/`limit` metadata and merges
  /// into local storage. Returns the updated [PaginationMeta].
  Future<PaginationMeta> loadNextPage();

  /// Executes a debounced remote search (when online) that caches results
  /// locally. Uses [requestId] to drop stale responses and cancels superseded
  /// in-flight network requests.
  Future<void> searchRemote(String query, {required int requestId});

  /// Best-effort remote refresh for a single contact's full detail view.
  Future<void> refreshContactDetail(String localId);

  /// Creates a contact locally (optimistic, pending sync) and enqueues sync.
  Future<Contact> createContact(ContactDraft draft);

  /// Updates a contact locally (optimistic, pending sync) and coalesces/enqueues.
  Future<Contact> updateContact(String localId, ContactDraft draft);

  /// Soft-deletes a contact locally (optimistic) and coalesces/enqueues DELETE.
  /// If the contact was created offline and never synced, it is purged locally.
  Future<void> deleteContact(String localId);

  /// Attempts to flush all due pending items in the sync queue.
  Future<void> syncPendingChanges();

  /// Resets failed queue items (optionally scoped to one contact) and flushes.
  Future<void> retryFailedSync({String? contactLocalId});
}
