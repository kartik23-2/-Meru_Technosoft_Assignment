import 'dart:async';

import 'package:contacts_manager/core/di/providers.dart';
import 'package:contacts_manager/domain/entities/app_failure.dart';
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
  late MockContactsRepository mockRepo;
  late StreamController<List<Contact>> contactsController;
  late StreamController<SyncSummary> syncController;

  setUpAll(() {
    registerFallbackValue(ContactSortOption.defaultOrder);
  });

  setUp(() {
    mockRepo = MockContactsRepository();
    contactsController = StreamController<List<Contact>>.broadcast();
    syncController = StreamController<SyncSummary>.broadcast();

    when(
      () => mockRepo.watchContacts(
        query: any(named: 'query'),
        sort: any(named: 'sort'),
      ),
    ).thenAnswer((_) => contactsController.stream);
    when(() => mockRepo.watchSyncSummary())
        .thenAnswer((_) => syncController.stream);
    when(() => mockRepo.getPaginationMeta())
        .thenAnswer((_) async => const PaginationMeta());
    when(() => mockRepo.searchRemote(any(), requestId: any(named: 'requestId')))
        .thenAnswer((_) async {});
    when(() => mockRepo.deleteContact(any())).thenAnswer((_) async {});
    when(() => mockRepo.retryFailedSync(contactLocalId: any(named: 'contactLocalId')))
        .thenAnswer((_) async {});
  });

  tearDown(() async {
    await contactsController.close();
    await syncController.close();
  });

  Widget buildSubject() {
    return ProviderScope(
      overrides: [
        contactsRepositoryProvider.overrideWithValue(mockRepo),
      ],
      child: const MaterialApp(
        home: ContactsListScreen(),
      ),
    );
  }

  testWidgets('shows offline empty state with retry on first run without internet', (tester) async {
    when(() => mockRepo.refreshContacts()).thenThrow(const NoConnectionFailure());

    await tester.pumpWidget(buildSubject());
    contactsController.add(const []);
    syncController.add(const SyncSummary(isOnline: false));
    await tester.pumpAndSettle();

    expect(find.text('You’re offline'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('renders contacts with initials fallback and sync badge, and confirms delete', (tester) async {
    when(() => mockRepo.refreshContacts()).thenAnswer(
      (_) async => const PaginationMeta(
        totalRemoteCount: 2,
        lastSyncedSkip: 2,
        hasMore: false,
      ),
    );

    final alice = sampleContact(
      localId: 'loc_1',
      firstName: 'Alice',
      lastName: 'Wonder',
      email: 'alice@example.com',
      phone: '+1 555-0101',
      syncStatus: SyncStatus.pending,
    );

    await tester.pumpWidget(buildSubject());
    contactsController.add([alice]);
    syncController.add(const SyncSummary(isOnline: true, pendingCount: 1));
    await tester.pumpAndSettle();

    expect(find.text('Alice Wonder'), findsOneWidget);
    expect(find.text('AW'), findsOneWidget);
    expect(find.text('alice@example.com'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);

    // Tap delete icon -> Cancel keeps contact.
    await tester.tap(find.byTooltip('Delete contact'));
    await tester.pumpAndSettle();
    expect(find.text('Delete contact?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    verifyNever(() => mockRepo.deleteContact(any()));

    // Tap delete again -> Confirm calls repository.
    await tester.tap(find.byTooltip('Delete contact'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    verify(() => mockRepo.deleteContact('loc_1')).called(1);
  });

  testWidgets('debounces search input and does not fire per keystroke', (tester) async {
    when(() => mockRepo.refreshContacts()).thenAnswer(
      (_) async => const PaginationMeta(hasMore: false),
    );

    await tester.pumpWidget(buildSubject());
    contactsController.add([sampleContact()]);
    syncController.add(const SyncSummary(isOnline: true));
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'e');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(searchField, 'em');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(searchField, 'emi');
    await tester.pump(const Duration(milliseconds: 100));

    // Debounce window (350ms) has not elapsed yet.
    verifyNever(
      () => mockRepo.searchRemote(any(), requestId: any(named: 'requestId')),
    );

    await tester.pump(const Duration(milliseconds: 400));
    verify(
      () => mockRepo.searchRemote('emi', requestId: any(named: 'requestId')),
    ).called(1);
  });
}
