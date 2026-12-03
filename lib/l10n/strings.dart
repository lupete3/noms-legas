/// Textes de l'interface en français, swahili et anglais.
class S {
  const S(this.lang);
  final String lang;

  static const supported = ['fr', 'sw', 'en'];

  static const Map<String, String> languageNames = {
    'fr': 'Français',
    'sw': 'Kiswahili',
    'en': 'English',
  };

  static const Map<String, Map<String, String>> _t = {
    'appSubtitle': {
      'fr': 'Le sens des noms lega',
      'sw': 'Maana ya majina ya Kilega',
      'en': 'The meaning of Lega names',
    },
    'searchHint': {
      'fr': 'Chercher un nom, un mot…',
      'sw': 'Tafuta jina, neno…',
      'en': 'Search a name, a word…',
    },
    'explore': {'fr': 'Explorer', 'sw': 'Gundua', 'en': 'Explore'},
    'favorites': {'fr': 'Favoris', 'sw': 'Vipendwa', 'en': 'Favourites'},
    'about': {'fr': 'À propos', 'sw': 'Kuhusu', 'en': 'About'},
    'nameOfDay': {'fr': 'Nom du jour', 'sw': 'Jina la leo', 'en': 'Name of the day'},
    'all': {'fr': 'Tout', 'sw': 'Yote', 'en': 'All'},
    'names': {'fr': 'Noms', 'sw': 'Majina', 'en': 'Names'},
    'expressions': {'fr': 'Proverbes', 'sw': 'Methali', 'en': 'Proverbs'},
    'name': {'fr': 'Nom', 'sw': 'Jina', 'en': 'Name'},
    'expression': {'fr': 'Proverbe / expression', 'sw': 'Methali / msemo', 'en': 'Proverb / saying'},
    'results': {'fr': 'résultats', 'sw': 'matokeo', 'en': 'results'},
    'noResults': {
      'fr': 'Aucun résultat. Essayez sans accents ou avec un autre mot.',
      'sw': 'Hakuna matokeo. Jaribu neno lingine.',
      'en': 'No results. Try another word.',
    },
    'translations': {'fr': 'Traductions', 'sw': 'Tafsiri', 'en': 'Translations'},
    'culturalNote': {'fr': 'Sens culturel', 'sw': 'Maana ya kitamaduni', 'en': 'Cultural meaning'},
    'proverb': {'fr': 'Proverbe associé', 'sw': 'Methali inayohusiana', 'en': 'Related proverb'},
    'pending': {
      'fr': 'Traduction proposée, en attente de validation',
      'sw': 'Tafsiri iliyopendekezwa, inasubiri kuthibitishwa',
      'en': 'Suggested translation, awaiting validation',
    },
    'share': {'fr': 'Partager', 'sw': 'Shiriki', 'en': 'Share'},
    'shareImage': {'fr': 'Partager en image', 'sw': 'Shiriki kama picha', 'en': 'Share as image'},
    'shareText': {'fr': 'Partager le texte', 'sw': 'Shiriki maandishi', 'en': 'Share text'},
    'copy': {'fr': 'Copier', 'sw': 'Nakili', 'en': 'Copy'},
    'copied': {'fr': 'Copié', 'sw': 'Imenakiliwa', 'en': 'Copied'},
    'addFavorite': {'fr': 'Ajouter aux favoris', 'sw': 'Ongeza kwenye vipendwa', 'en': 'Add to favourites'},
    'removeFavorite': {'fr': 'Retirer des favoris', 'sw': 'Ondoa kwenye vipendwa', 'en': 'Remove from favourites'},
    'noFavorites': {
      'fr': 'Touchez le cœur sur une fiche pour la retrouver ici.',
      'sw': 'Gusa moyo kwenye jina ili ulipate hapa.',
      'en': 'Tap the heart on an entry to keep it here.',
    },
    'interfaceLanguage': {'fr': 'Langue de l’application', 'sw': 'Lugha ya programu', 'en': 'App language'},
    'theme': {'fr': 'Apparence', 'sw': 'Mwonekano', 'en': 'Appearance'},
    'themeSystem': {'fr': 'Automatique', 'sw': 'Kiotomatiki', 'en': 'Automatic'},
    'themeLight': {'fr': 'Clair', 'sw': 'Mwanga', 'en': 'Light'},
    'themeDark': {'fr': 'Sombre', 'sw': 'Giza', 'en': 'Dark'},
    'aboutTitle': {'fr': 'Une mémoire vivante', 'sw': 'Kumbukumbu hai', 'en': 'A living memory'},
    'aboutBody': {
      'fr': 'Chez les Balega, le nom raconte une histoire : la circonstance d’une naissance, une leçon du Bwami, une mémoire de famille. Cette application rassemble ces noms et proverbes avec leur sens en français, en swahili et en anglais, pour que chaque Lega, où qu’il soit, puisse retrouver le sien. Elle fonctionne sans connexion internet.',
      'sw': 'Kwa Balega, jina husimulia hadithi: hali ya kuzaliwa, funzo la Bwami, kumbukumbu ya familia. Programu hii inakusanya majina na methali hizi pamoja na maana zake kwa Kifaransa, Kiswahili na Kiingereza, ili kila Mlega, popote alipo, apate jina lake. Inafanya kazi bila intaneti.',
      'en': 'Among the Balega, a name tells a story: the circumstances of a birth, a lesson from the Bwami, a family memory. This app gathers these names and proverbs with their meaning in French, Swahili and English, so that every Lega, wherever they live, can find their own. It works without an internet connection.',
    },
    'sources': {'fr': 'Sources', 'sw': 'Vyanzo', 'en': 'Sources'},
    'sourcesBody': {
      'fr': 'Corpus de Pierre Bulambo Lunanga (Grand Séminaire de philosophie Saint Mbaga Tuzinde, 2004), enrichi en 2025 par Pierre Matabaro Chubaka. Utilisé avec l’autorisation des auteurs.',
      'sw': 'Mkusanyiko wa Pierre Bulambo Lunanga (Seminari Kuu ya falsafa Saint Mbaga Tuzinde, 2004), uliopanuliwa mwaka 2025 na Pierre Matabaro Chubaka. Umetumika kwa idhini ya waandishi.',
      'en': 'Corpus by Pierre Bulambo Lunanga (Saint Mbaga Tuzinde Major Seminary of Philosophy, 2004), expanded in 2025 by Pierre Matabaro Chubaka. Used with the authors’ permission.',
    },
    'validation': {'fr': 'Validation', 'sw': 'Uthibitisho', 'en': 'Validation'},
    'validationBody': {
      'fr': 'Les traductions marquées d’un point orange ont été ajoutées pour compléter le corpus et attendent la relecture du comité de locuteurs. Une erreur ? Signalez-la : chaque correction rend ce patrimoine plus juste.',
      'sw': 'Tafsiri zenye alama ya rangi ya chungwa zimeongezwa ili kukamilisha mkusanyiko na zinasubiri kuhakikiwa na kamati ya wazungumzaji. Umeona kosa? Tujulishe.',
      'en': 'Translations marked with an orange dot were added to complete the corpus and await review by the committee of speakers. Spotted a mistake? Let us know.',
    },
    'entriesCount': {'fr': 'entrées', 'sw': 'maingizo', 'en': 'entries'},
    'version': {'fr': 'Version', 'sw': 'Toleo', 'en': 'Version'},
    'privacy': {
      'fr': 'Aucune donnée personnelle n’est collectée. Vos favoris restent sur votre téléphone.',
      'sw': 'Hakuna taarifa binafsi inayokusanywa. Vipendwa vyako vinabaki kwenye simu yako.',
      'en': 'No personal data is collected. Your favourites stay on your phone.',
    },
    'browseByLetter': {'fr': 'Par lettre', 'sw': 'Kwa herufi', 'en': 'By letter'},
    'clear': {'fr': 'Effacer', 'sw': 'Futa', 'en': 'Clear'},
    'shareFooter': {
      'fr': 'Kilega · le sens des noms lega',
      'sw': 'Kilega · maana ya majina ya Kilega',
      'en': 'Kilega · the meaning of Lega names',
    },
  };

  String t(String key) => _t[key]?[lang] ?? _t[key]?['fr'] ?? key;

  /// Libellé court d'une langue de traduction.
  static String langLabel(String code) {
    switch (code) {
      case 'sw':
        return 'SW';
      case 'en':
        return 'EN';
      default:
        return 'FR';
    }
  }
}
