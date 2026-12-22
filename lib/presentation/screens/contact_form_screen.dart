import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../domain/entities/contact.dart';
import '../providers/contact_detail_provider.dart';
import '../providers/contact_form_controller.dart';
import '../widgets/state_views.dart';

class ContactFormScreen extends ConsumerStatefulWidget {
  const ContactFormScreen({
    super.key,
    this.contactLocalId,
  });

  final String? contactLocalId;

  bool get isEditing => contactLocalId != null;

  @override
  ConsumerState<ContactFormScreen> createState() => _ContactFormScreenState();
}

class _ContactFormScreenState extends ConsumerState<ContactFormScreen> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _companyController = TextEditingController();
  final _titleController = TextEditingController();
  final _cityController = TextEditingController();
  final _countryController = TextEditingController();

  bool _prefilled = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        ref.read(contactFormControllerProvider.notifier).reset();
      }
    });
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _companyController.dispose();
    _titleController.dispose();
    _cityController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _prefill(Contact contact) {
    if (_prefilled) return;
    _prefilled = true;
    _firstNameController.text = contact.firstName;
    _lastNameController.text = contact.lastName;
    _emailController.text = contact.email;
    _phoneController.text = contact.phone;
    _companyController.text = contact.companyName ?? '';
    _titleController.text = contact.companyTitle ?? '';
    _cityController.text = contact.addressCity ?? '';
    _countryController.text = contact.addressCountry ?? '';
  }

  Future<void> _onSavePressed() async {
    FocusScope.of(context).unfocus();

    final draft = ContactDraft(
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      companyName: _companyController.text,
      companyTitle: _titleController.text,
      addressCity: _cityController.text,
      addressCountry: _countryController.text,
    );

    final saved = await ref.read(contactFormControllerProvider.notifier).submit(
          editingLocalId: widget.contactLocalId,
          draft: draft,
        );

    if (saved == null || !mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.isEditing
              ? 'Updated “${saved.fullName}” (queued to sync)'
              : 'Created “${saved.fullName}” (queued to sync)',
        ),
      ),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.contacts);
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(contactFormControllerProvider);
    final editingId = widget.contactLocalId;

    if (editingId != null) {
      final contactAsync = ref.watch(contactDetailProvider(editingId));
      return Scaffold(
        appBar: AppBar(title: const Text('Edit contact')),
        body: SafeArea(
          child: contactAsync.when(
            loading: () => const ContactsLoadingView(),
            error: (_, _) => const FullScreenMessageState(
              icon: Icons.error_outline,
              title: 'Unable to load contact',
              subtitle: 'Please return and try again.',
            ),
            data: (contact) {
              if (contact == null) {
                return const FullScreenMessageState(
                  icon: Icons.person_off_outlined,
                  title: 'Contact not found',
                  subtitle: 'This contact may have been deleted.',
                );
              }
              _prefill(contact);
              return _buildForm(formState);
            },
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('New contact')),
      body: SafeArea(child: _buildForm(formState)),
    );
  }

  Widget _buildForm(ContactFormState formState) {
    final notifier = ref.read(contactFormControllerProvider.notifier);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (formState.submitError != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    formState.submitError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              TextField(
                key: const Key('firstNameField'),
                controller: _firstNameController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'First name *',
                  prefixIcon: const Icon(Icons.person_outline),
                  errorText: formState.firstNameError,
                ),
                onChanged: (_) => notifier.clearFieldError('firstName'),
              ),
              const SizedBox(height: 14),
              TextField(
                key: const Key('lastNameField'),
                controller: _lastNameController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'Last name',
                  prefixIcon: const Icon(Icons.person_outline),
                  errorText: formState.lastNameError,
                ),
                onChanged: (_) => notifier.clearFieldError('lastName'),
              ),
              const SizedBox(height: 14),
              TextField(
                key: const Key('emailField'),
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                decoration: InputDecoration(
                  labelText: 'Email *',
                  hintText: 'name@example.com',
                  prefixIcon: const Icon(Icons.email_outlined),
                  errorText: formState.emailError,
                ),
                onChanged: (_) => notifier.clearFieldError('email'),
              ),
              const SizedBox(height: 14),
              TextField(
                key: const Key('phoneField'),
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'Phone *',
                  hintText: '+1 555-010-9999',
                  prefixIcon: const Icon(Icons.phone_outlined),
                  errorText: formState.phoneError,
                ),
                onChanged: (_) => notifier.clearFieldError('phone'),
              ),
              const SizedBox(height: 20),
              Text(
                'Optional details',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('companyField'),
                controller: _companyController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Company',
                  prefixIcon: Icon(Icons.business_outlined),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                key: const Key('titleField'),
                controller: _titleController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Job title',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                key: const Key('cityField'),
                controller: _cityController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'City',
                  prefixIcon: Icon(Icons.location_city_outlined),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                key: const Key('countryField'),
                controller: _countryController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Country',
                  prefixIcon: Icon(Icons.public_outlined),
                ),
                onSubmitted: (_) => _onSavePressed(),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                key: const Key('saveContactButton'),
                onPressed: formState.isSubmitting ? null : _onSavePressed,
                icon: formState.isSubmitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_outlined),
                label: Text(
                  formState.isSubmitting
                      ? 'Saving…'
                      : (widget.isEditing ? 'Save changes' : 'Save contact'),
                ),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
