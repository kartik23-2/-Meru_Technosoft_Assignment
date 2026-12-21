import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/screens/contact_detail_screen.dart';
import '../../presentation/screens/contact_form_screen.dart';
import '../../presentation/screens/contacts_list_screen.dart';

/// Named route constants used across the app instead of raw string literals.
abstract final class AppRoutes {
  static const String contacts = '/';
  static const String createContact = '/contacts/new';

  static String contactDetail(String localId) =>
      '/contacts/${Uri.encodeComponent(localId)}';

  static String editContact(String localId) =>
      '/contacts/${Uri.encodeComponent(localId)}/edit';
}

final goRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.contacts,
    routes: [
      GoRoute(
        path: AppRoutes.contacts,
        builder: (context, state) => const ContactsListScreen(),
      ),
      GoRoute(
        path: AppRoutes.createContact,
        builder: (context, state) => const ContactFormScreen(),
      ),
      GoRoute(
        path: '/contacts/:id',
        builder: (context, state) {
          final id = Uri.decodeComponent(state.pathParameters['id'] ?? '');
          return ContactDetailScreen(contactLocalId: id);
        },
        routes: [
          GoRoute(
            path: 'edit',
            builder: (context, state) {
              final id = Uri.decodeComponent(state.pathParameters['id'] ?? '');
              return ContactFormScreen(contactLocalId: id);
            },
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
