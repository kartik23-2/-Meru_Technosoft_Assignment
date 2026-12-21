import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/di/providers.dart';
import '../../domain/entities/contact.dart';
import '../../domain/validators/contact_validator.dart';

class ContactFormState {
  const ContactFormState({
    this.isSubmitting = false,
    this.firstNameError,
    this.lastNameError,
    this.emailError,
    this.phoneError,
    this.submitError,
  });

  final bool isSubmitting;
  final String? firstNameError;
  final String? lastNameError;
  final String? emailError;
  final String? phoneError;
  final String? submitError;

  bool get hasValidationErrors =>
      firstNameError != null ||
      lastNameError != null ||
      emailError != null ||
      phoneError != null;

  ContactFormState copyWith({
    bool? isSubmitting,
    String? firstNameError,
    bool clearFirstNameError = false,
    String? lastNameError,
    bool clearLastNameError = false,
    String? emailError,
    bool clearEmailError = false,
    String? phoneError,
    bool clearPhoneError = false,
    String? submitError,
    bool clearSubmitError = false,
  }) {
    return ContactFormState(
      isSubmitting: isSubmitting ?? this.isSubmitting,
      firstNameError:
          clearFirstNameError ? null : (firstNameError ?? this.firstNameError),
      lastNameError:
          clearLastNameError ? null : (lastNameError ?? this.lastNameError),
      emailError: clearEmailError ? null : (emailError ?? this.emailError),
      phoneError: clearPhoneError ? null : (phoneError ?? this.phoneError),
      submitError: clearSubmitError ? null : (submitError ?? this.submitError),
    );
  }
}

final contactFormControllerProvider =
    NotifierProvider<ContactFormController, ContactFormState>(
  ContactFormController.new,
);

/// Manages create/edit form validation and prevents duplicate submissions
/// (double-tap Save) via a synchronous `isSubmitting` guard.
class ContactFormController extends Notifier<ContactFormState> {
  @override
  ContactFormState build() => const ContactFormState();

  void reset() {
    state = const ContactFormState();
  }

  void clearFieldError(String field) {
    switch (field) {
      case 'firstName':
        state = state.copyWith(clearFirstNameError: true, clearSubmitError: true);
      case 'lastName':
        state = state.copyWith(clearLastNameError: true, clearSubmitError: true);
      case 'email':
        state = state.copyWith(clearEmailError: true, clearSubmitError: true);
      case 'phone':
        state = state.copyWith(clearPhoneError: true, clearSubmitError: true);
    }
  }

  /// Validates [draft] and saves via create or update use case.
  /// Returns the saved [Contact] on success, or `null` if validation failed,
  /// a submission is already in flight, or storage returned an error.
  Future<Contact?> submit({
    String? editingLocalId,
    required ContactDraft draft,
  }) async {
    // Synchronous double-tap guard.
    if (state.isSubmitting) return null;

    final firstNameError = ContactValidator.validateFirstName(draft.firstName);
    final lastNameError = ContactValidator.validateLastName(draft.lastName);
    final emailError = ContactValidator.validateEmail(draft.email);
    final phoneError = ContactValidator.validatePhone(draft.phone);

    if (firstNameError != null ||
        lastNameError != null ||
        emailError != null ||
        phoneError != null) {
      state = ContactFormState(
        isSubmitting: false,
        firstNameError: firstNameError,
        lastNameError: lastNameError,
        emailError: emailError,
        phoneError: phoneError,
      );
      return null;
    }

    state = const ContactFormState(isSubmitting: true);

    try {
      final Contact saved;
      if (editingLocalId == null) {
        saved = await ref.read(createContactUseCaseProvider)(draft);
      } else {
        saved = await ref.read(updateContactUseCaseProvider)(
          editingLocalId,
          draft,
        );
      }
      if (ref.mounted) {
        state = const ContactFormState(isSubmitting: false);
      }
      return saved;
    } catch (_) {
      if (ref.mounted) {
        state = const ContactFormState(
          isSubmitting: false,
          submitError: 'Unable to save contact. Please try again.',
        );
      }
      return null;
    }
  }
}
