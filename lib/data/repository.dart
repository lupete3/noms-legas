import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import 'entry.dart';
import 'text_utils.dart';

enum EntryFilter { all, names, expressions }

/// Charge le dictionnaire intégré (assets) et fournit la recherche hors-ligne.
class Repository {
  Repository._(this.entries);

  final List<Entry> entries;

  static Future<Repository> load() async {
    final raw = await rootBundle.loadString('assets/data/lega_dictionnaire.json');
    final list = (jsonDecode(raw) as List)
        .map((e) => Entry.fromJson(e as Map<String, dynamic>))
        .toList();
    return Repository._(list);
  }

  List<String> get letters {
    final set = <String>{for (final e in entries) e.letter};
    final list = set.toList()..sort();
    return list;
  }

  Entry? byId(int id) {
    for (final e in entries) {
      if (e.id == id) return e;
    }
    return null;
  }

  /// Le « nom du jour » : un nom différent chaque jour, le même pour tout le
  /// monde à une date donnée.
  Entry entryOfTheDay(DateTime date) {
    final names = entries.where((e) => !e.isExpression && e.fr.isNotEmpty).toList();
    final pool = names.isEmpty ? entries : names;
    final day = DateTime(date.year, date.month, date.day)
        .difference(DateTime(2024, 1, 1))
        .inDays;
    final index = (day * 7919).abs() % pool.length;
    return pool[index];
  }

  List<Entry> search(String query, {EntryFilter filter = EntryFilter.all, String? letter}) {
    Iterable<Entry> base = entries;
    if (filter == EntryFilter.names) base = base.where((e) => !e.isExpression);
    if (filter == EntryFilter.expressions) base = base.where((e) => e.isExpression);
    if (letter != null) base = base.where((e) => e.letter == letter);

    final q = normalize(query);
    if (q.isEmpty) return base.toList();

    final scored = <MapEntry<Entry, int>>[];
    for (final e in base) {
      int score;
      if (e.nKilega == q) {
        score = 0;
      } else if (e.nKilega.startsWith(q)) {
        score = 1;
      } else if (e.nKilega.contains(q)) {
        score = 2;
      } else if (_wordStarts(e.nAll, q)) {
        score = 3;
      } else if (e.nAll.contains(q)) {
        score = 4;
      } else {
        continue;
      }
      scored.add(MapEntry(e, score));
    }
    scored.sort((a, b) {
      final c = a.value.compareTo(b.value);
      return c != 0 ? c : a.key.id.compareTo(b.key.id);
    });
    return scored.map((m) => m.key).toList();
  }

  static bool _wordStarts(String haystack, String q) {
    if (haystack.startsWith(q)) return true;
    return haystack.contains(' $q');
  }
}
