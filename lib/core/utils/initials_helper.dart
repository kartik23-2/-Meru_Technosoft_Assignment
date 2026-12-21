import 'package:characters/characters.dart';

/// Extracts up to two grapheme-safe uppercase initials from a name.
///
/// Uses `characters` so emojis, accented letters, CJK characters, and
/// surrogate pairs never throw a `RangeError` or split code points.
String extractInitials(String firstName, String lastName) {
  final first = firstName.trim();
  final last = lastName.trim();

  if (first.isEmpty && last.isEmpty) return '?';

  final buffer = StringBuffer();
  if (first.isNotEmpty) {
    buffer.write(first.characters.first);
  }
  if (last.isNotEmpty) {
    buffer.write(last.characters.first);
  } else if (first.characters.length > 1) {
    final words =
        first.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.length > 1) {
      buffer.write(words[1].characters.first);
    }
  }

  final result = buffer.toString().toUpperCase();
  return result.isEmpty ? '?' : result;
}
