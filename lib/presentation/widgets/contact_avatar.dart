import 'package:material_ui/material_ui.dart';

import '../../core/utils/initials_helper.dart';

/// Displays a contact's network avatar with a deterministic, grapheme-safe
/// initials fallback for missing URLs or offline/failed image loads.
class ContactAvatar extends StatelessWidget {
  const ContactAvatar({
    super.key,
    required this.firstName,
    required this.lastName,
    this.imageUrl,
    this.radius = 24,
  });

  final String firstName;
  final String lastName;
  final String? imageUrl;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initials = extractInitials(firstName, lastName);
    final url = imageUrl?.trim();
    final hasUrl = url != null && url.isNotEmpty;
    final diameter = radius * 2;

    final fallback = Container(
      width: diameter,
      height: diameter,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _avatarColor(theme.colorScheme, firstName + lastName),
        shape: BoxShape.circle,
      ),
      child: Text(
        initials,
        style: theme.textTheme.titleMedium?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w600,
          fontSize: radius * 0.72,
        ),
      ),
    );

    if (!hasUrl) return fallback;

    return ClipOval(
      child: Image.network(
        url,
        width: diameter,
        height: diameter,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return fallback;
        },
      ),
    );
  }

  Color _avatarColor(ColorScheme scheme, String seed) {
    final palette = [
      scheme.primaryContainer,
      scheme.secondaryContainer,
      scheme.tertiaryContainer,
    ];
    final hash = seed.codeUnits.fold<int>(0, (acc, code) => acc + code);
    return palette[hash % palette.length];
  }
}
