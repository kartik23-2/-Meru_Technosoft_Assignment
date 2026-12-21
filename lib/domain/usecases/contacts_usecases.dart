import '../entities/contact.dart';
import '../entities/paginated_result.dart';
import '../entities/sync_operation.dart';
import '../repositories/contacts_repository.dart';

class WatchContactsUseCase {
  const WatchContactsUseCase(this._repository);

  final ContactsRepository _repository;

  Stream<List<Contact>> call({
    String query = '',
    ContactSortOption sort = ContactSortOption.defaultOrder,
  }) {
    return _repository.watchContacts(query: query, sort: sort);
  }
}

class WatchContactByIdUseCase {
  const WatchContactByIdUseCase(this._repository);

  final ContactsRepository _repository;

  Stream<Contact?> call(String localId) {
    return _repository.watchContactById(localId);
  }
}

class WatchSyncSummaryUseCase {
  const WatchSyncSummaryUseCase(this._repository);

  final ContactsRepository _repository;

  Stream<SyncSummary> call() => _repository.watchSyncSummary();
}

class GetPaginationMetaUseCase {
  const GetPaginationMetaUseCase(this._repository);

  final ContactsRepository _repository;

  Future<PaginationMeta> call() => _repository.getPaginationMeta();
}

class RefreshContactsUseCase {
  const RefreshContactsUseCase(this._repository);

  final ContactsRepository _repository;

  Future<PaginationMeta> call() => _repository.refreshContacts();
}

class LoadNextPageUseCase {
  const LoadNextPageUseCase(this._repository);

  final ContactsRepository _repository;

  Future<PaginationMeta> call() => _repository.loadNextPage();
}

class SearchContactsRemoteUseCase {
  const SearchContactsRemoteUseCase(this._repository);

  final ContactsRepository _repository;

  Future<void> call(String query, {required int requestId}) {
    return _repository.searchRemote(query, requestId: requestId);
  }
}

class RefreshContactDetailUseCase {
  const RefreshContactDetailUseCase(this._repository);

  final ContactsRepository _repository;

  Future<void> call(String localId) {
    return _repository.refreshContactDetail(localId);
  }
}

class CreateContactUseCase {
  const CreateContactUseCase(this._repository);

  final ContactsRepository _repository;

  Future<Contact> call(ContactDraft draft) => _repository.createContact(draft);
}

class UpdateContactUseCase {
  const UpdateContactUseCase(this._repository);

  final ContactsRepository _repository;

  Future<Contact> call(String localId, ContactDraft draft) {
    return _repository.updateContact(localId, draft);
  }
}

class DeleteContactUseCase {
  const DeleteContactUseCase(this._repository);

  final ContactsRepository _repository;

  Future<void> call(String localId) => _repository.deleteContact(localId);
}

class SyncPendingChangesUseCase {
  const SyncPendingChangesUseCase(this._repository);

  final ContactsRepository _repository;

  Future<void> call() => _repository.syncPendingChanges();
}

class RetryFailedSyncUseCase {
  const RetryFailedSyncUseCase(this._repository);

  final ContactsRepository _repository;

  Future<void> call({String? contactLocalId}) {
    return _repository.retryFailedSync(contactLocalId: contactLocalId);
  }
}
