import 'package:material_ui/material_ui.dart';

import '../../domain/entities/sync_operation.dart';

/// Persistent strip below the app bar surfacing offline mode, active sync,
/// pending queue count, and failed items with a one-tap Retry control.
class SyncBanner extends StatelessWidget {
  const SyncBanner({
    super.key,
    required this.summary,
    required this.onRetryPressed,
  });

  final SyncSummary summary;
  final VoidCallback onRetryPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final bool showBanner = !summary.isOnline ||
        summary.isSyncing ||
        summary.pendingCount > 0 ||
        summary.failedCount > 0;

    if (!showBanner) return const SizedBox.shrink();

    final (Color bg, Color fg, IconData icon, String text, bool showRetry) =
        _resolveBannerContent(scheme);

    return Material(
      color: bg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            if (summary.isSyncing)
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: fg,
                ),
              )
            else
              Icon(icon, size: 18, color: fg),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: fg,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            if (showRetry) ...[
              const SizedBox(width: 8),
              TextButton(
                onPressed: onRetryPressed,
                style: TextButton.styleFrom(
                  foregroundColor: fg,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  minimumSize: const Size(0, 32),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  (Color, Color, IconData, String, bool) _resolveBannerContent(
    ColorScheme scheme,
  ) {
    if (summary.failedCount > 0) {
      final count = summary.failedCount;
      final label = count == 1 ? '1 change failed to sync' : '$count changes failed to sync';
      return (
        scheme.errorContainer,
        scheme.onErrorContainer,
        Icons.sync_problem_outlined,
        label,
        summary.isOnline,
      );
    }

    if (!summary.isOnline) {
      final pending = summary.pendingCount;
      final label = pending > 0
          ? 'Offline — $pending pending ${pending == 1 ? 'change' : 'changes'} queued'
          : 'Offline — showing saved contacts';
      return (
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
        Icons.cloud_off_outlined,
        label,
        false,
      );
    }

    if (summary.isSyncing) {
      return (
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
        Icons.sync,
        'Syncing pending changes…',
        false,
      );
    }

    final pending = summary.pendingCount;
    return (
      scheme.tertiaryContainer,
      scheme.onTertiaryContainer,
      Icons.schedule,
      '$pending pending ${pending == 1 ? 'change' : 'changes'} waiting to retry',
      true,
    );
  }
}
