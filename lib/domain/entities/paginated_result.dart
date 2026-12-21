import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginated_result.freezed.dart';

/// Metadata describing remote pagination progress cached locally.
@freezed
abstract class PaginationMeta with _$PaginationMeta {
  const factory PaginationMeta({
    @Default(0) int totalRemoteCount,
    @Default(0) int lastSyncedSkip,
    @Default(true) bool hasMore,
    DateTime? lastRefreshAt,
  }) = _PaginationMeta;
}
