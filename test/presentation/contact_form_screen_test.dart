import 'dart:async';

import 'package:contacts_manager/core/di/providers.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:contacts_manager/domain/repositories/contacts_repository.dart';
import 'package:contacts_manager/presentation/screens/contact_form_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fixtures.dart';

class MockContactsRepository extends Mock implements ContactsRepository {}

void main() {
  late MockContactsRepository mockRepo;

  setUpAll(() {
    registerFallbackValue(sampleDraft());
  });

  setUp(() {
    mockRepo = MockContactsRepository();
  });

  Widget buildSubject({String? editingLocalId}) {
    final router = GoRouter(
      initialLocation: '/form',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('Home')),
        ),
        GoRoute(
          path: '/form',
          builder: (_, _) => ContactFormScreen(contactLocalId: editingLocalId),
        ),
      ],
    );

    return ProviderScope(
      overrides: [
        contactsRepositoryProvider.overrideWithValue(mockRepo),
      ],
      child: MaterialApp.router(routerConfig: router),
    );
  }

  testWidgets('shows inline validation messages for invalid inputs', (tester) async {
    await tester.pumpWidget(buildSubject());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('firstNameField')), '   ');
    await tester.enterText(find.byKey(const Key('emailField')), 'not-an-email');
    await tester.enterText(find.byKey(const Key('phoneField')), '12ab');

    final saveButton = find.byKey(const Key('saveContactButton'));
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('First name is required.'), findsOneWidget);
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.text('Phone number contains invalid characters.'), findsOneWidget);
    verifyNever(() => mockRepo.createContact(any()));
  });

  testWidgets('prevents duplicate submissions on double-tap Save', (tester) async {
    final completer = Completer<Contact>();
    when(() => mockRepo.createContact(any()))
        .thenAnswer((_) => completer.future);

    await tester.pumpWidget(buildSubject());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('firstNameField')), 'Aarav');
    await tester.enterText(
      find.byKey(const Key('emailField')),
      'aarav@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('phoneField')),
      '+91 98765 43210',
    );

    final saveButton = find.byKey(const Key('saveContactButton'));
    await tester.ensureVisible(saveButton);

    // Double-tap Save rapidly while first call is pending.
    await tester.tap(saveButton);
    await tester.pump();
    await tester.tap(saveButton, warnIfMissed: false);
    await tester.pump();

    verify(() => mockRepo.createContact(any())).called(1);

    completer.complete(sampleContact(localId: 'loc_new'));
    await tester.pumpAndSettle();
  });

  testWidgets('edit mode pre-fills fields and calls updateContact', (tester) async {
    final existing = sampleContact(
      localId: 'srv_1',
      firstName: 'Emily',
      lastName: 'Johnson',
      email: 'emily@example.com',
      phone: '+1 555-0100',
    );
    when(() => mockRepo.watchContactById('srv_1'))
        .thenAnswer((_) => Stream.value(existing));
    when(() => mockRepo.updateContact('srv_1', any()))
        .thenAnswer((_) async => existing.copyWith(firstName: 'Emilia'));

    await tester.pumpWidget(buildSubject(editingLocalId: 'srv_1'));
    await tester.pumpAndSettle();

    expect(find.text('Emily'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('firstNameField')), 'Emilia');

    final saveButton = find.byKey(const Key('saveContactButton'));
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    verify(() => mockRepo.updateContact('srv_1', any())).called(1);
  });
}
