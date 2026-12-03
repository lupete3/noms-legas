# Kilega – le sens des noms lega

Application Flutter hors-ligne : 680 noms et proverbes kilega traduits en français, swahili et anglais.

## Contenu

- `assets/data/lega_dictionnaire.json` : le dictionnaire intégré, lu au démarrage et chargé en mémoire. La recherche est instantanée et marche sans internet.
- `lib/` : le code de l'application (Explorer, Favoris, À propos, fiche détaillée avec partage en image).
- `android/` : le projet Android (package `org.lega.kilega`, cible API 36).
- `.github/workflows/build.yml` : compile l'APK et l'AAB automatiquement sur GitHub.

## Compiler

### Option A : GitHub Actions (sans rien installer)

1. Créer un dépôt GitHub (privé si vous voulez) et y pousser ce dossier.
2. Onglet **Actions** → le workflow « Build Android » se lance tout seul.
3. À la fin, télécharger `kilega-apk` (pour installer sur un téléphone) et `kilega-aab` (pour le Play Store) dans la section *Artifacts*.

### Option B : sur votre PC

```bash
flutter pub get
flutter test
flutter run                      # sur un téléphone branché
flutter build apk --release      # APK de test
flutter build appbundle --release  # AAB pour le Play Store
```

## Signer pour le Play Store

1. Créer la clé (une seule fois, à garder précieusement) :
   ```bash
   keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. **Sur GitHub** : Settings → Secrets → Actions, ajouter
   `KEYSTORE_BASE64` (sortie de `base64 -w0 upload-keystore.jks`), `KEYSTORE_PASSWORD`, `KEY_ALIAS` (`upload`), `KEY_PASSWORD`.
   **Sur PC** : copier la clé dans `android/app/upload-keystore.jks` et créer `android/key.properties` :
   ```
   storeFile=upload-keystore.jks
   storePassword=...
   keyAlias=upload
   keyPassword=...
   ```
Sans clé, l'APK est signé avec une clé de test : il s'installe sur un téléphone, mais il ne peut pas être envoyé au Play Store.

## Mettre à jour le dictionnaire

Remplacer `assets/data/lega_dictionnaire.json`, augmenter `version:` dans `pubspec.yaml` (ex. `1.0.1+2`), puis recompiler.
Chaque entrée a ce format :

```json
{"id":1,"kilega":"Abala","fr":"Le beau","sw":"Mrembo","en":"The handsome one",
 "note":"Homme très beau, admiré","proverb":"…","type":"nom","letter":"A","auto":["sw","en"]}
```

`auto` liste les traductions ajoutées pour compléter le corpus : elles s'affichent avec un point orange « en attente de validation ». Une fois qu'une traduction est validée par le comité, retirez sa langue de `auto`.

## Publication Play Store

- `store/` : textes de la fiche (FR, EN, SW), questionnaires, icône 512 et bannière 1024 × 500.
- `docs/privacy_policy.html` : politique de confidentialité, publiée par GitHub Pages à l'adresse
  https://lupete3.github.io/noms-legas/privacy_policy.html (Settings → Pages → branche `main`, dossier `/docs`).
