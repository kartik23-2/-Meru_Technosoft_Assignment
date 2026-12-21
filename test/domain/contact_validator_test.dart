import 'package:contacts_manager/domain/validators/contact_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ContactValidator.validateFirstName', () {
    test('rejects null, empty, and whitespace-only values', () {
      expect(ContactValidator.validateFirstName(null), isNotNull);
      expect(ContactValidator.validateFirstName(''), isNotNull);
      expect(ContactValidator.validateFirstName('   '), isNotNull);
    });

    test('accepts normal and Unicode names', () {
      expect(ContactValidator.validateFirstName('Aarav'), isNull);
      expect(ContactValidator.validateFirstName('José'), isNull);
      expect(ContactValidator.validateFirstName('山田'), isNull);
    });

    test('rejects names longer than 100 characters', () {
      expect(ContactValidator.validateFirstName('a' * 101), isNotNull);
      expect(ContactValidator.validateFirstName('a' * 100), isNull);
    });
  });

  group('ContactValidator.validateLastName', () {
    test('allows empty or null last name', () {
      expect(ContactValidator.validateLastName(null), isNull);
      expect(ContactValidator.validateLastName(''), isNull);
    });

    test('rejects last names longer than 100 characters', () {
      expect(ContactValidator.validateLastName('b' * 101), isNotNull);
    });
  });

  group('ContactValidator.validateEmail', () {
    test('rejects empty and malformed emails', () {
      expect(ContactValidator.validateEmail(''), isNotNull);
      expect(ContactValidator.validateEmail('abc'), isNotNull);
      expect(ContactValidator.validateEmail('a@b'), isNotNull);
      expect(ContactValidator.validateEmail('foo@bar.'), isNotNull);
      expect(ContactValidator.validateEmail('foo bar@baz.com'), isNotNull);
      expect(ContactValidator.validateEmail('@example.com'), isNotNull);
    });

    test('accepts valid email addresses', () {
      expect(ContactValidator.validateEmail('user@example.com'), isNull);
      expect(
        ContactValidator.validateEmail(' first.last+tag@sub.domain.org '),
        isNull,
      );
    });
  });

  group('ContactValidator.validatePhone', () {
    test('rejects empty, invalid chars, too short, and too long phones', () {
      expect(ContactValidator.validatePhone(''), isNotNull);
      expect(ContactValidator.validatePhone('123abc4567'), isNotNull);
      expect(ContactValidator.validatePhone('12345'), isNotNull);
      expect(ContactValidator.validatePhone('--- ---'), isNotNull);
      expect(ContactValidator.validatePhone('1234567890123456'), isNotNull);
    });

    test('accepts formatted international and local numbers', () {
      expect(ContactValidator.validatePhone('+1 (555) 010-9999'), isNull);
      expect(ContactValidator.validatePhone('+91 9876543210'), isNull);
      expect(ContactValidator.validatePhone('5551234'), isNull);
    });
  });
}
