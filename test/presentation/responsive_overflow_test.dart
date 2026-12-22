import 'package:contacts_manager/core/di/providers.dart';
import 'package:contacts_manager/core/utils/initials_helper.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:contacts_manager/domain/entities/paginated_result.dart';
import 'package:contacts_manager/domain/entities/sync_operation.dart';
import 'package:contacts_manager/domain/repositories/contacts_repository.dart';
import 'package:contacts_manager/presentation/screens/contacts_list_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fixtures.dart';

class MockContactsRepository extends Mock implements ContactsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(ContactSortOption.defaultOrder);
  });

  test('extractInitials handles emojis, accented, CJK, and empty strings safely', () {
    expect(extractInitials('', ''), '?');
    expect(extractInitials('José', 'Álvarez'), 'JÁ');
    expect(extractInitials('🚀Rocket', 'Team'), '🚀T');
    expect(extractInitials('山田', '太郎'), '山太');
    expect(extractInitials('Single Word', ''), 'SW');
  });

  for (final scenario in [
    (name: 'small portrait 320x568 with 2x textScale', size: const Size(320, 568), scale: 2.0),
    (name: 'landscape 800x360 with 1.5x textScale', size: const Size(800, 360), scale: 1.5),
  ]) {
    testWidgets('renders long unicode names without overflow (${scenario.name})', (tester) async {
      final mockRepo = MockContactsRepository();
      final contacts = [
        sampleContact(
          localId: 'long_1',
          firstName: 'Aleksandr Bartholomew Christopher',
          lastName: '🚀✨ ExtraordinarilyLongSurnameWithNoSpacesAtAll',
          email: 'very.long.email.address.testing.overflow@subdomain.example.org',
          phone: '+44 (0) 20 7946 0958',
          syncStatus: SyncStatus.failed,
        ),
        sampleContact(
          localId: 'empty_2',
          firstName: '山田太郎',
          lastName: '',
          email: '',
          phone: '',
        ),
      ];

      when(
        () => mockRepo.watchContacts(
          query: any(named: 'query'),
          sort: any(named: 'sort'),
        ),
      ).thenAnswer((_) => Stream.value(contacts));
      when(() => mockRepo.watchSyncSummary()).thenAnswer(
        (_) => Stream.value(
          const SyncSummary(isOnline: true, failedCount: 1),
        ),
      );
      when(() => mockRepo.getPaginationMeta()).thenAnswer(
        (_) async => const PaginationMeta(hasMore: false),
      );
      when(() => mockRepo.refreshContacts()).thenAnswer(
        (_) async => const PaginationMeta(hasMore: false),
      );

      tester.view.physicalSize = scenario.size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            contactsRepositoryProvider.overrideWithValue(mockRepo),
          ],
          child: MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(scenario.scale),
              ),
              child: child!,
            ),
            home: const ContactsListScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
