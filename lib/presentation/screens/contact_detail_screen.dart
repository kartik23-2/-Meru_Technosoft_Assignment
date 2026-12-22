import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/di/providers.dart';
import '../../core/router/app_router.dart';
import '../../domain/entities/contact.dart';
import '../providers/contact_detail_provider.dart';
import '../widgets/contact_avatar.dart';
import '../widgets/delete_contact_dialog.dart';
import '../widgets/state_views.dart';
import '../widgets/sync_status_badge.dart';

class ContactDetailScreen extends ConsumerStatefulWidget {
  const ContactDetailScreen({
    super.key,
    required this.contactLocalId,
  });

  final String contactLocalId;

  @override
  ConsumerState<ContactDetailScreen> createState() =>
      _ContactDetailScreenState();
}

class _ContactDetailScreenState extends ConsumerState<ContactDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Best-effort refresh while UI always renders from local DB stream.
    unawaited(
      ref.read(refreshContactDetailUseCaseProvider)(widget.contactLocalId),
    );
  }

  Future<void> _handleDelete(Contact contact) async {
    final confirmed = await showDeleteContactDialog(
      context,
      contactName: contact.fullName,
    );
    if (!confirmed || !mounted) return;

    await ref.read(deleteContactUseCaseProvider)(contact.localId);
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted “${contact.fullName}”')),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.contacts);
    }
  }

  @override
  Widget build(BuildContext context) {
    final contactAsync = ref.watch(contactDetailProvider(widget.contactLocalId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact details'),
        actions: contactAsync.maybeWhen(
          data: (contact) => contact == null
              ? const []
              : [
                  IconButton(
                    tooltip: 'Edit contact',
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () =>
                        context.push(AppRoutes.editContact(contact.localId)),
                  ),
                  IconButton(
                    tooltip: 'Delete contact',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _handleDelete(contact),
                  ),
                ],
          orElse: () => const [],
        ),
      ),
      body: SafeArea(
        child: contactAsync.when(
          loading: () => const ContactsLoadingView(),
          error: (_, _) => const FullScreenMessageState(
            icon: Icons.error_outline,
            title: 'Unable to load contact',
            subtitle: 'Please go back and try opening this contact again.',
          ),
          data: (contact) {
            if (contact == null) {
              return FullScreenMessageState(
                icon: Icons.person_off_outlined,
                title: 'Contact not found',
                subtitle: 'This contact may have been deleted.',
                actionLabel: 'Back to list',
                onAction: () => context.go(AppRoutes.contacts),
              );
            }
            return _ContactDetailContent(
              contact: contact,
              onRetrySync: () {
                ref.read(retryFailedSyncUseCaseProvider)(
                  contactLocalId: contact.localId,
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _ContactDetailContent extends StatelessWidget {
  const _ContactDetailContent({
    required this.contact,
    required this.onRetrySync,
  });

  final Contact contact;
  final VoidCallback onRetrySync;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      ContactAvatar(
                        firstName: contact.firstName,
                        lastName: contact.lastName,
                        imageUrl: contact.imageUrl,
                        radius: 44,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        contact.fullName,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (_hasValue(contact.companyTitle) ||
                          _hasValue(contact.companyName)) ...[
                        const SizedBox(height: 4),
                        Text(
                          [contact.companyTitle, contact.companyName]
                              .whereType<String>()
                              .where((s) => s.trim().isNotEmpty)
                              .join(' • '),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        alignment: WrapAlignment.center,
                        children: [
                          SyncStatusBadge(
                            status: contact.syncStatus,
                            showWhenSynced: true,
                          ),
                          if (contact.syncStatus == SyncStatus.failed)
                            TextButton.icon(
                              onPressed: onRetrySync,
                              icon: const Icon(Icons.refresh, size: 16),
                              label: const Text('Retry sync'),
                            ),
                        ],
                      ),
                      if (contact.syncError != null &&
                          contact.syncStatus == SyncStatus.failed) ...[
                        const SizedBox(height: 8),
                        Text(
                          contact.syncError!,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.error,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _InfoSection(
                title: 'Contact information',
                rows: [
                  _InfoRow(
                    icon: Icons.email_outlined,
                    label: 'Email',
                    value: contact.email,
                  ),
                  _InfoRow(
                    icon: Icons.phone_outlined,
                    label: 'Phone',
                    value: contact.phone,
                  ),
                  if (_hasValue(contact.username))
                    _InfoRow(
                      icon: Icons.alternate_email,
                      label: 'Username',
                      value: contact.username!,
                    ),
                ],
              ),
              if (contact.formattedAddress.isNotEmpty) ...[
                const SizedBox(height: 12),
                _InfoSection(
                  title: 'Address',
                  rows: [
                    _InfoRow(
                      icon: Icons.location_on_outlined,
                      label: 'Location',
                      value: contact.formattedAddress,
                    ),
                  ],
                ),
              ],
              if (_hasAnyWorkOrEducation(contact)) ...[
                const SizedBox(height: 12),
                _InfoSection(
                  title: 'Work & Education',
                  rows: [
                    if (_hasValue(contact.companyName))
                      _InfoRow(
                        icon: Icons.business_outlined,
                        label: 'Company',
                        value: contact.companyName!,
                      ),
                    if (_hasValue(contact.companyTitle))
                      _InfoRow(
                        icon: Icons.badge_outlined,
                        label: 'Title',
                        value: contact.companyTitle!,
                      ),
                    if (_hasValue(contact.companyDepartment))
                      _InfoRow(
                        icon: Icons.apartment_outlined,
                        label: 'Department',
                        value: contact.companyDepartment!,
                      ),
                    if (_hasValue(contact.university))
                      _InfoRow(
                        icon: Icons.school_outlined,
                        label: 'University',
                        value: contact.university!,
                      ),
                  ],
                ),
              ],
              if (_hasAnyPersonal(contact)) ...[
                const SizedBox(height: 12),
                _InfoSection(
                  title: 'Personal',
                  rows: [
                    if (contact.age != null)
                      _InfoRow(
                        icon: Icons.cake_outlined,
                        label: 'Age',
                        value: '${contact.age}',
                      ),
                    if (_hasValue(contact.birthDate))
                      _InfoRow(
                        icon: Icons.calendar_today_outlined,
                        label: 'Birth date',
                        value: contact.birthDate!,
                      ),
                    if (_hasValue(contact.gender))
                      _InfoRow(
                        icon: Icons.person_outline,
                        label: 'Gender',
                        value: contact.gender!,
                      ),
                    if (_hasValue(contact.bloodGroup))
                      _InfoRow(
                        icon: Icons.bloodtype_outlined,
                        label: 'Blood group',
                        value: contact.bloodGroup!,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  bool _hasValue(String? s) => s != null && s.trim().isNotEmpty;

  bool _hasAnyWorkOrEducation(Contact c) =>
      _hasValue(c.companyName) ||
      _hasValue(c.companyTitle) ||
      _hasValue(c.companyDepartment) ||
      _hasValue(c.university);

  bool _hasAnyPersonal(Contact c) =>
      c.age != null ||
      _hasValue(c.birthDate) ||
      _hasValue(c.gender) ||
      _hasValue(c.bloodGroup);
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({
    required this.title,
    required this.rows,
  });

  final String title;
  final List<_InfoRow> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ...rows,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final display = value.trim().isEmpty ? 'Not provided' : value.trim();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                SelectableText(
                  display,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: value.trim().isEmpty
                        ? theme.colorScheme.outline
                        : theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
