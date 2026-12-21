import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import '../../domain/entities/contact.dart';

/// Watches a single contact from Drift SQLite by [localId].
final contactDetailProvider =
    StreamProvider.family<Contact?, String>((ref, localId) {
  return ref.watch(watchContactByIdUseCaseProvider)(localId);
});
