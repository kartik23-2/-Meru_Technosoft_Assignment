/// Pure Dart validator for create/edit contact form inputs.
abstract final class ContactValidator {
  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$',
  );

  static final RegExp _allowedPhoneCharsRegex = RegExp(r'^\+?[\d\s\-()]+$');
  static final RegExp _digitsOnlyRegex = RegExp(r'\d');

  static String? validateFirstName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'First name is required.';
    }
    if (trimmed.length > 100) {
      return 'First name must be 100 characters or fewer.';
    }
    return null;
  }

  static String? validateLastName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length > 100) {
      return 'Last name must be 100 characters or fewer.';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Email address is required.';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Phone number is required.';
    }
    if (!_allowedPhoneCharsRegex.hasMatch(trimmed)) {
      return 'Phone number contains invalid characters.';
    }
    final digitCount = _digitsOnlyRegex.allMatches(trimmed).length;
    if (digitCount < 7 || digitCount > 15) {
      return 'Enter a valid phone number (7–15 digits).';
    }
    return null;
  }
}
