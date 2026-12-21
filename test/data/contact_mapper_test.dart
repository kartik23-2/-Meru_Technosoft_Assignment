import 'package:contacts_manager/data/models/contact_mapper.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('ContactMapper', () {
    test('serverLocalId formats deterministic key', () {
      expect(ContactMapper.serverLocalId(42), 'srv_42');
    });

    test('computeFullNameLower normalizes whitespace and case', () {
      expect(
        ContactMapper.computeFullNameLower('  Emily ', ' Johnson  '),
        'emily johnson',
      );
      expect(ContactMapper.computeFullNameLower('Cher', ''), 'cher');
    });

    test('draftToApiPayload trims fields and omits blank optionals', () {
      final payload = ContactMapper.draftToApiPayload(
        const ContactDraft(
          firstName: '  Aarav ',
          lastName: ' Mehta ',
          email: ' aarav@example.com ',
          phone: ' +91 9876543210 ',
          companyName: '   ',
          companyTitle: '',
          addressCity: 'Pune',
          addressCountry: '  ',
        ),
      );

      expect(payload['firstName'], 'Aarav');
      expect(payload['lastName'], 'Mehta');
      expect(payload['email'], 'aarav@example.com');
      expect(payload['phone'], '+91 9876543210');
      expect(payload.containsKey('company'), isFalse);
      expect(payload['address'], {'city': 'Pune'});
    });

    test('dtoToCompanion maps nested address and company fields', () {
      final dto = sampleUserDto(id: 7);
      final companion = ContactMapper.dtoToCompanion(
        dto,
        sortOrder: 6,
        updatedAt: fixtureNow,
      );

      expect(companion.localId.value, 'srv_7');
      expect(companion.serverId.value, 7);
      expect(companion.fullNameLower.value, 'emily johnson');
      expect(companion.addressCity.value, 'Phoenix');
      expect(companion.companyName.value, 'Acme Corp');
      expect(companion.sortOrder.value, 6);
    });
  });

  group('Contact entity helpers', () {
    test('fullName falls back to Unnamed Contact when blank', () {
      final unnamed = sampleContact(firstName: ' ', lastName: '');
      expect(unnamed.fullName, 'Unnamed Contact');
    });
  });
}
