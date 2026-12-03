const Map<String, String> _accents = {
  'à': 'a', 'á': 'a', 'â': 'a', 'ä': 'a', 'ã': 'a', 'å': 'a',
  'ç': 'c',
  'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e',
  'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i',
  'ñ': 'n',
  'ò': 'o', 'ó': 'o', 'ô': 'o', 'ö': 'o', 'õ': 'o',
  'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u',
  'ý': 'y', 'ÿ': 'y',
  'œ': 'oe', 'æ': 'ae',
};

/// Met en minuscules, retire les accents, les apostrophes et la ponctuation,
/// pour qu'une recherche « bwami » trouve « Bwâmi » et « u’abene » trouve
/// « U’abene ».
String normalize(String input) {
  final lower = input.toLowerCase();
  final buf = StringBuffer();
  var lastWasSpace = false;
  for (final rune in lower.runes) {
    final ch = String.fromCharCode(rune);
    final mapped = _accents[ch] ?? ch;
    final code = mapped.codeUnitAt(0);
    final isAlphaNum = (code >= 97 && code <= 122) || (code >= 48 && code <= 57);
    if (isAlphaNum) {
      buf.write(mapped);
      lastWasSpace = false;
    } else if (ch == ' ' || ch == '-' || ch == '/' || ch == ',') {
      if (!lastWasSpace) {
        buf.write(' ');
        lastWasSpace = true;
      }
    }
    // Les apostrophes (’ ' `) et autres signes sont simplement ignorés.
  }
  return buf.toString().trim();
}
