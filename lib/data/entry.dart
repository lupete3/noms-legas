import 'text_utils.dart';

/// Une entrée du dictionnaire : un nom ou une expression en kilega
/// avec ses traductions.
class Entry {
  Entry({
    required this.id,
    required this.kilega,
    required this.fr,
    required this.sw,
    required this.en,
    required this.note,
    required this.proverb,
    required this.type,
    required this.letter,
    required this.auto,
  })  : nKilega = normalize(kilega),
        nAll = normalize('$fr $sw $en $note');

  final int id;
  final String kilega;
  final String fr;
  final String sw;
  final String en;
  final String note;
  final String proverb;

  /// 'nom' ou 'expression'
  final String type;
  final String letter;

  /// Langues dont la traduction a été ajoutée et attend une validation
  /// par le comité (ex. ['en', 'sw']).
  final List<String> auto;

  /// Versions normalisées (sans accents ni apostrophes) pour la recherche.
  final String nKilega;
  final String nAll;

  bool get isExpression => type == 'expression';

  String translation(String lang) {
    switch (lang) {
      case 'sw':
        return sw;
      case 'en':
        return en;
      default:
        return fr;
    }
  }

  bool isAuto(String lang) => auto.contains(lang);

  factory Entry.fromJson(Map<String, dynamic> j) => Entry(
        id: j['id'] as int,
        kilega: (j['kilega'] ?? '') as String,
        fr: (j['fr'] ?? '') as String,
        sw: (j['sw'] ?? '') as String,
        en: (j['en'] ?? '') as String,
        note: (j['note'] ?? '') as String,
        proverb: (j['proverb'] ?? '') as String,
        type: (j['type'] ?? 'nom') as String,
        letter: (j['letter'] ?? '#') as String,
        auto: ((j['auto'] ?? const []) as List).cast<String>(),
      );
}
