import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import '../../domain/entities/sync_operation.dart';

/// Streams the aggregate connectivity & pending/failed sync queue status.
final syncSummaryProvider = StreamProvider<SyncSummary>((ref) {
  return ref.watch(watchSyncSummaryUseCaseProvider)();
});
