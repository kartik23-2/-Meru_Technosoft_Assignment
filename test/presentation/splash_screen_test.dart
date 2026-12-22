import 'package:contacts_manager/core/di/providers.dart';
import 'package:contacts_manager/core/router/app_router.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:contacts_manager/domain/entities/paginated_result.dart';
import 'package:contacts_manager/domain/entities/sync_operation.dart';
import 'package:contacts_manager/domain/repositories/contacts_repository.dart';
import 'package:contacts_manager/presentation/screens/splash_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

class MockContactsRepository extends Mock implements ContactsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(ContactSortOption.defaultOrder);
  });

  testWidgets('renders brand wordmark and transitions to contacts after animation', (tester) async {
    final mockRepo = MockContactsRepository();
    when(
      () => mockRepo.watchContacts(
        query: any(named: 'query'),
        sort: any(named: 'sort'),
      ),
    ).thenAnswer((_) => Stream.value(const []));
    when(() => mockRepo.watchSyncSummary())
        .thenAnswer((_) => Stream.value(const SyncSummary()));
    when(() => mockRepo.getPaginationMeta())
        .thenAnswer((_) async => const PaginationMeta(hasMore: false));
    when(() => mockRepo.refreshContacts())
        .thenAnswer((_) async => const PaginationMeta(hasMore: false));

    final router = GoRouter(
      initialLocation: AppRoutes.splash,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (_, _) => const SplashScreen(
            duration: Duration(milliseconds: 300),
            holdAfterComplete: Duration(milliseconds: 50),
          ),
        ),
        GoRoute(
          path: AppRoutes.contacts,
          builder: (_, _) => const Scaffold(body: Text('Contacts Ready')),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contactsRepositoryProvider.overrideWithValue(mockRepo),
        ],
        child: MaterialApp.router(routerConfig: router),
      ),
    );

    // Mid-animation: splash brand elements are present.
    await tester.pump(const Duration(milliseconds: 220));
    expect(find.text('CONTACTS MANAGER'), findsOneWidget);
    expect(find.text('OFFLINE-FIRST'), findsOneWidget);

    // Complete animation + hold -> navigates cleanly to contacts route.
    await tester.pumpAndSettle();
    expect(find.text('Contacts Ready'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders cleanly without overflow on small screen and 2x textScale', (tester) async {
    final mockRepo = MockContactsRepository();
    when(() => mockRepo.getPaginationMeta())
        .thenAnswer((_) async => const PaginationMeta(hasMore: false));
    when(() => mockRepo.refreshContacts())
        .thenAnswer((_) async => const PaginationMeta(hasMore: false));

    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = GoRouter(
      initialLocation: AppRoutes.splash,
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (_, _) => const SplashScreen(
            duration: Duration(milliseconds: 200),
            holdAfterComplete: Duration(milliseconds: 50),
          ),
        ),
        GoRoute(
          path: AppRoutes.contacts,
          builder: (_, _) => const Scaffold(body: Text('Done')),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contactsRepositoryProvider.overrideWithValue(mockRepo),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(2.0),
            ),
            child: child!,
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 180));
    expect(tester.takeException(), isNull);
    await tester.pumpAndSettle();
    expect(find.text('Done'), findsOneWidget);
  });
}
