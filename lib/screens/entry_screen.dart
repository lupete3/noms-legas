import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../data/entry.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/entry_tile.dart';

class EntryScreen extends StatefulWidget {
  const EntryScreen({super.key, required this.entry});
  final Entry entry;

  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen> {
  final _cardKey = GlobalKey();
  bool _sharing = false;

  Entry get e => widget.entry;

  String _shareText(AppState app) {
    final b = StringBuffer('${e.kilega}\n');
    for (final l in app.translationOrder) {
      final t = e.translation(l);
      if (t.isNotEmpty) b.writeln('${S.langLabel(l)} · $t');
    }
    if (e.note.isNotEmpty) b.writeln('\n${e.note}');
    b.write('\n— ${app.s.t('shareFooter')}');
    return b.toString();
  }

  Future<void> _shareImage(AppState app) async {
    setState(() => _sharing = true);
    try {
      final boundary = _cardKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final dir = await getTemporaryDirectory();
      final safe = e.kilega.replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_');
      final file = File('${dir.path}/kilega_$safe.png');
      await file.writeAsBytes(bytes!.buffer.asUint8List());
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'image/png')],
        text: _shareText(app),
      );
    } catch (_) {
      await Share.share(_shareText(app));
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  void _openShareSheet(AppState app) {
    final s = app.s;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.image_outlined),
              title: Text(s.t('shareImage')),
              onTap: () {
                Navigator.pop(ctx);
                _shareImage(app);
              },
            ),
            ListTile(
              leading: const Icon(Icons.notes_rounded),
              title: Text(s.t('shareText')),
              onTap: () {
                Navigator.pop(ctx);
                Share.share(_shareText(app));
              },
            ),
            ListTile(
              leading: const Icon(Icons.copy_rounded),
              title: Text(s.t('copy')),
              onTap: () {
                Navigator.pop(ctx);
                Clipboard.setData(ClipboardData(text: _shareText(app)));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(s.t('copied')), duration: const Duration(seconds: 2)),
                );
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final s = app.s;
    final lc = context.lc;
    final fav = app.isFavorite(e);

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: fav ? s.t('removeFavorite') : s.t('addFavorite'),
            icon: Icon(fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                color: fav ? lc.accent : null),
            onPressed: () => app.toggleFavorite(e),
          ),
          IconButton(
            tooltip: s.t('share'),
            icon: _sharing
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.ios_share_rounded),
            onPressed: _sharing ? null : () => _openShareSheet(app),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          RepaintBoundary(
            key: _cardKey,
            child: _HeroCard(entry: e, app: app),
          ),
          const SizedBox(height: 20),
          _SectionTitle(s.t('translations')),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: lc.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: lc.line),
            ),
            child: Column(
              children: [
                for (final (i, l) in app.translationOrder.indexed) ...[
                  if (i > 0) Divider(height: 1, color: lc.line),
                  _TranslationRow(
                    lang: l,
                    text: e.translation(l),
                    pending: e.isAuto(l),
                    pendingLabel: s.t('pending'),
                  ),
                ],
              ],
            ),
          ),
          if (e.note.isNotEmpty) ...[
            const SizedBox(height: 20),
            _SectionTitle(s.t('culturalNote')),
            const SizedBox(height: 8),
            _TextCard(text: e.note),
          ],
          if (e.proverb.isNotEmpty) ...[
            const SizedBox(height: 20),
            _SectionTitle(s.t('proverb')),
            const SizedBox(height: 8),
            _TextCard(text: e.proverb, italic: true),
          ],
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: _sharing ? null : () => _shareImage(app),
            icon: const Icon(Icons.ios_share_rounded),
            label: Text(s.t('shareImage')),
            style: FilledButton.styleFrom(
              backgroundColor: lc.accent,
              foregroundColor: lc.card,
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

/// Carte principale, aussi utilisée comme image de partage (WhatsApp, etc.).
class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.entry, required this.app});
  final Entry entry;
  final AppState app;

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    final s = app.s;
    final meaning = entry.translation(app.lang).isNotEmpty ? entry.translation(app.lang) : entry.fr;
    return Container(
      decoration: BoxDecoration(color: lc.hero, borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: CircleDotPainter(color: lc.onHero.withValues(alpha: 0.07)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: lc.onHero.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    entry.isExpression ? s.t('expression') : s.t('name'),
                    style: TextStyle(fontSize: 12, color: lc.onHero, fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 16),
                SelectableText(
                  entry.kilega,
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: entry.isExpression ? 28 : 40,
                    fontWeight: FontWeight.w700,
                    color: lc.onHero,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  meaning,
                  style: TextStyle(fontSize: 19, color: lc.onHero.withValues(alpha: 0.94), height: 1.35),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CustomPaint(
                        painter: CircleDotPainter(color: lc.pending, spacing: 18, radius: 6),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.t('shareFooter'),
                        style: TextStyle(fontSize: 12, color: lc.onHero.withValues(alpha: 0.6)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TranslationRow extends StatelessWidget {
  const _TranslationRow({
    required this.lang,
    required this.text,
    required this.pending,
    required this.pendingLabel,
  });

  final String lang;
  final String text;
  final bool pending;
  final String pendingLabel;

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            padding: const EdgeInsets.symmetric(vertical: 3),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: lc.accentSoft,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              S.langLabel(lang),
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: lc.accent),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  text.isEmpty ? '—' : text,
                  style: TextStyle(fontSize: 16, height: 1.35, color: lc.ink),
                ),
                if (pending) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      PendingDot(color: lc.pending),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          pendingLabel,
                          style: TextStyle(fontSize: 12, color: lc.muted),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Text(
          text.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
            color: context.lc.muted,
          ),
        ),
      );
}

class _TextCard extends StatelessWidget {
  const _TextCard({required this.text, this.italic = false});
  final String text;
  final bool italic;

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: lc.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: lc.line),
      ),
      child: SelectableText(
        text,
        style: TextStyle(
          fontSize: 16,
          height: 1.45,
          color: lc.ink,
          fontStyle: italic ? FontStyle.italic : FontStyle.normal,
          fontFamily: italic ? displayFont : null,
        ),
      ),
    );
  }
}
