import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_operation.freezed.dart';

/// Type of mutation stored in the persistent offline sync queue.
enum SyncOperationType {
  create,
  update,
  delete;

  static SyncOperationType fromStorage(String value) {
    return SyncOperationType.values.firstWhere(
      (op) => op.name == value,
      orElse: () => SyncOperationType.update,
    );
  }
}

/// Status of an individual entry in the sync queue.
enum SyncQueueStatus {
  pending,
  failed;

  static SyncQueueStatus fromStorage(String value) {
    return SyncQueueStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => SyncQueueStatus.pending,
    );
  }
}

/// Immutable representation of a queued offline mutation.
@freezed
abstract class SyncQueueItem with _$SyncQueueItem {
  const factory SyncQueueItem({
    required int id,
    required String contactLocalId,
    required SyncOperationType operation,
    required String payloadJson,
    @Default(0) int attemptCount,
    @Default(5) int maxAttempts,
    DateTime? nextRetryAt,
    String? lastError,
    @Default(SyncQueueStatus.pending) SyncQueueStatus status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SyncQueueItem;
}

/// Aggregate snapshot exposed to UI banners and status indicators.
@freezed
abstract class SyncSummary with _$SyncSummary {
  const SyncSummary._();

  const factory SyncSummary({
    @Default(0) int pendingCount,
    @Default(0) int failedCount,
    @Default(false) bool isSyncing,
    @Default(true) bool isOnline,
    String? lastError,
  }) = _SyncSummary;

  bool get hasPendingWork => pendingCount > 0 || failedCount > 0;
}
