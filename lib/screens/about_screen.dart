import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../theme.dart';

/// Adresse e-mail affichée pour signaler une erreur. À remplir avant publication.
const String kContactEmail = 'lupeteplacide@gmail.com';
const String kAppVersion = '1.0.0';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final s = app.s;
    final lc = context.lc;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              s.t('about'),
              style: TextStyle(
                fontFamily: displayFont,
                fontSize: 34,
                fontWeight: FontWeight.w700,
                color: lc.ink,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _Card(children: [
            _Label(s.t('interfaceLanguage')),
            const SizedBox(height: 10),
            SegmentedButton<String>(
              showSelectedIcon: false,
              segments: [
                for (final l in S.supported)
                  ButtonSegment(value: l, label: Text(S.languageNames[l]!)),
              ],
              selected: {app.lang},
              onSelectionChanged: (v) => app.setLang(v.first),
            ),
            const SizedBox(height: 18),
            _Label(s.t('theme')),
            const SizedBox(height: 10),
            SegmentedButton<ThemeMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: ThemeMode.system, label: _OneLine(s.t('themeSystem'))),
                ButtonSegment(value: ThemeMode.light, label: _OneLine(s.t('themeLight'))),
                ButtonSegment(value: ThemeMode.dark, label: _OneLine(s.t('themeDark'))),
              ],
              selected: {app.themeMode},
              onSelectionChanged: (v) => app.setThemeMode(v.first),
            ),
          ]),
          const SizedBox(height: 14),
          _Card(children: [
            Text(
              s.t('aboutTitle'),
              style: TextStyle(
                fontFamily: displayFont,
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: lc.ink,
              ),
            ),
            const SizedBox(height: 10),
            Text(s.t('aboutBody'), style: TextStyle(fontSize: 15, height: 1.5, color: lc.ink)),
            const SizedBox(height: 14),
            Text(
              '${app.repo.entries.length} ${s.t('entriesCount')}',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: lc.accent),
            ),
          ]),
          const SizedBox(height: 14),
          _Card(children: [
            _Label(s.t('sources')),
            const SizedBox(height: 8),
            Text(s.t('sourcesBody'), style: TextStyle(fontSize: 15, height: 1.5, color: lc.ink)),
          ]),
          const SizedBox(height: 14),
          _Card(children: [
            _Label(s.t('validation')),
            const SizedBox(height: 8),
            Text(s.t('validationBody'), style: TextStyle(fontSize: 15, height: 1.5, color: lc.ink)),
            if (kContactEmail.isNotEmpty) ...[
              const SizedBox(height: 10),
              SelectableText(
                kContactEmail,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: lc.accent),
              ),
            ],
          ]),
          const SizedBox(height: 20),
          Text(
            '${s.t('privacy')}\n${s.t('version')} $kAppVersion',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, height: 1.5, color: lc.muted),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: lc.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: lc.line),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w600,
          color: context.lc.muted,
        ),
      );
}

/// Libellé de bouton sur une seule ligne : rétrécit au lieu de passer à la ligne.
class _OneLine extends StatelessWidget {
  const _OneLine(this.text);
  final String text;

  @override
  Widget build(BuildContext context) =>
      FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1, softWrap: false));
}
