
import 'dart:convert';

class DiseaseTextFormatter {
  static String format(String value) {
    dynamic decoded;

    try {
      decoded = jsonDecode(value.trim());
    } catch (_) {
      decoded = null;
    }

    final text = decoded == null ? value : _extract(decoded);

    return text
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(
          RegExp(r'</(?:p|div|li|h[1-6])\s*>', caseSensitive: false),
          '\n',
        )
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll(
          RegExp(
            r'\b(?:subtitle|description|title|content|heading|body|text)\b\s*:\s*',
            caseSensitive: false,
          ),
          '\n',
        )
        .replaceAll(RegExp(r'[\[\]{}"]'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&#160;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll(RegExp(r'[ \t]+'), ' ')
        .replaceAll(RegExp(r' *\n *'), '\n')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n')
        .trim();
  }

  static String _extract(dynamic data) {
    if (data is String) return data;

    if (data is List) {
      return data
          .map(_extract)
          .where((text) => text.trim().isNotEmpty)
          .join('\n\n');
    }

    if (data is Map) {
      const keys = [
        'subtitle',
        'title',
        'heading',
        'description',
        'content',
        'text',
        'body',
        'solution',
        'treatment',
        'management',
        'details',
      ];

      final parts = <String>[];

      for (final key in keys) {
        if (data.containsKey(key)) {
          final text = _extract(data[key]).trim();

          if (text.isNotEmpty && !parts.contains(text)) {
            parts.add(text);
          }
        }
      }

      if (parts.isNotEmpty) return parts.join('\n\n');

      return data.values
          .where((v) => v is String || v is List || v is Map)
          .map(_extract)
          .where((text) => text.trim().isNotEmpty)
          .join('\n\n');
    }

    return '';
  }
}
