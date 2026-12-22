import 'package:material_ui/material_ui.dart';

import '../../domain/entities/contact.dart';

/// Compact badge showing per-row sync state (`synced` / `pending` / `failed`).
class SyncStatusBadge extends StatelessWidget {
  const SyncStatusBadge({
    super.key,
    required this.status,
    this.showWhenSynced = false,
  });

  final SyncStatus status;
  final bool showWhenSynced;

  @override
  Widget build(BuildContext context) {
    if (status == SyncStatus.synced && !showWhenSynced) {
      return const SizedBox.shrink();
    }

    final scheme = Theme.of(context).colorScheme;
    final (label, icon, bg, fg) = switch (status) {
      SyncStatus.synced => (
          'Synced',
          Icons.cloud_done_outlined,
          scheme.secondaryContainer,
          scheme.onSecondaryContainer,
        ),
      SyncStatus.pending => (
          'Pending',
          Icons.cloud_upload_outlined,
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer,
        ),
      SyncStatus.failed => (
          'Sync failed',
          Icons.error_outline,
          scheme.errorContainer,
          scheme.onErrorContainer,
        ),
    };

    return Semantics(
      label: 'Sync status: $label',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: fg,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
