import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/entry.dart';
import '../data/repository.dart';
import '../l10n/strings.dart';

/// État global : dictionnaire, favoris, langue et thème (sauvegardés sur
/// le téléphone, jamais envoyés ailleurs).
class AppState extends ChangeNotifier {
  AppState(this.repo, this._prefs) {
    _lang = _prefs.getString(_kLang) ?? _deviceLang();
    _favorites = (_prefs.getStringList(_kFav) ?? const [])
        .map(int.tryParse)
        .whereType<int>()
        .toSet();
    _themeMode = ThemeMode.values[(_prefs.getInt(_kTheme) ?? 0).clamp(0, 2)];
  }

  static const _kLang = 'lang';
  static const _kFav = 'favorites';
  static const _kTheme = 'theme';

  final Repository repo;
  final SharedPreferences _prefs;

  late String _lang;
  late Set<int> _favorites;
  late ThemeMode _themeMode;

  String get lang => _lang;
  S get s => S(_lang);
  ThemeMode get themeMode => _themeMode;

  static String _deviceLang() {
    final code = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    return S.supported.contains(code) ? code : 'fr';
  }

  void setLang(String code) {
    if (!S.supported.contains(code) || code == _lang) return;
    _lang = code;
    _prefs.setString(_kLang, code);
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    _prefs.setInt(_kTheme, mode.index);
    notifyListeners();
  }

  /// Ordre d'affichage des traductions : la langue de l'interface d'abord.
  List<String> get translationOrder => [_lang, ...S.supported.where((l) => l != _lang)];

  bool isFavorite(Entry e) => _favorites.contains(e.id);

  void toggleFavorite(Entry e) {
    if (!_favorites.remove(e.id)) _favorites.add(e.id);
    _prefs.setStringList(_kFav, _favorites.map((i) => '$i').toList());
    notifyListeners();
  }

  List<Entry> get favorites {
    final list = repo.entries.where((e) => _favorites.contains(e.id)).toList();
    list.sort((a, b) => a.kilega.toLowerCase().compareTo(b.kilega.toLowerCase()));
    return list;
  }
}

/// Rend l'[AppState] accessible partout via `AppScope.of(context)`.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
      : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;

  static AppState read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
