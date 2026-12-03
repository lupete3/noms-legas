import 'package:flutter/material.dart';

import '../data/entry.dart';
import '../data/repository.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/entry_tile.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _controller = TextEditingController();
  String _query = '';
  EntryFilter _filter = EntryFilter.all;
  String? _letter;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _isBrowsing => _query.trim().isEmpty && _letter == null && _filter == EntryFilter.all;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final s = app.s;
    final lc = context.lc;
    final results = app.repo.search(_query, filter: _filter, letter: _letter);
    final letters = app.repo.letters;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverToBoxAdapter(child: _Header(subtitle: s.t('appSubtitle'))),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: TextField(
                controller: _controller,
                onChanged: (v) => setState(() => _query = v),
                textInputAction: TextInputAction.search,
                style: TextStyle(fontSize: 16, color: lc.ink),
                decoration: InputDecoration(
                  hintText: s.t('searchHint'),
                  hintStyle: TextStyle(color: lc.muted),
                  prefixIcon: Icon(Icons.search_rounded, color: lc.muted),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: s.t('clear'),
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _controller.clear();
                            setState(() => _query = '');
                          },
                        ),
                  filled: true,
                  fillColor: lc.card,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: lc.line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: lc.line),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: lc.accent, width: 1.6),
                  ),
                ),
              ),
            ),
          ),
          if (_isBrowsing)
            SliverToBoxAdapter(
              child: _DayCard(entry: app.repo.entryOfTheDay(DateTime.now())),
            ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (final f in EntryFilter.values)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(s.t(switch (f) {
                          EntryFilter.all => 'all',
                          EntryFilter.names => 'names',
                          EntryFilter.expressions => 'expressions',
                        })),
                        selected: _filter == f,
                        onSelected: (_) => setState(() => _filter = f),
                        showCheckmark: false,
                        selectedColor: lc.accentSoft,
                        backgroundColor: lc.card,
                        side: BorderSide(color: _filter == f ? lc.accent : lc.line),
                        labelStyle: TextStyle(
                          color: lc.ink,
                          fontWeight: _filter == f ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 46,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: letters.length,
                itemBuilder: (context, i) {
                  final l = letters[i];
                  final selected = l == _letter;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(19),
                      onTap: () => setState(() => _letter = selected ? null : l),
                      child: Container(
                        width: 38,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected ? lc.accent : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(color: selected ? lc.accent : lc.line),
                        ),
                        child: Text(
                          l,
                          style: TextStyle(
                            fontFamily: displayFont,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: selected ? lc.card : lc.ink,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
              child: Text(
                '${results.length} ${s.t('results')}',
                style: TextStyle(color: lc.muted, fontSize: 13, letterSpacing: 0.2),
              ),
            ),
          ),
          if (results.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  s.t('noResults'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: lc.muted, fontSize: 15),
                ),
              ),
            )
          else
            SliverList.separated(
              itemCount: results.length,
              itemBuilder: (context, i) => EntryTile(entry: results[i]),
              separatorBuilder: (context, i) => Divider(
                height: 1,
                indent: 20,
                endIndent: 20,
                color: lc.line,
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.subtitle});
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kilega',
                  style: TextStyle(
                    fontFamily: displayFont,
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    height: 1.05,
                    color: lc.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(fontSize: 15, color: lc.muted)),
              ],
            ),
          ),
          SizedBox(
            width: 52,
            height: 52,
            child: CustomPaint(
              painter: CircleDotPainter(color: lc.accent, spacing: 22, radius: 6),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({required this.entry});
  final Entry entry;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lc = context.lc;
    final s = app.s;
    final meaning = entry.translation(app.lang).isNotEmpty ? entry.translation(app.lang) : entry.fr;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Material(
        color: lc.hero,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => openEntry(context, entry),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: CircleDotPainter(color: lc.onHero.withValues(alpha: 0.07)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.t('nameOfDay').toUpperCase(),
                      style: TextStyle(
                        color: lc.pending,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      entry.kilega,
                      style: TextStyle(
                        fontFamily: displayFont,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: lc.onHero,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      meaning,
                      style: TextStyle(
                        fontSize: 17,
                        color: lc.onHero.withValues(alpha: 0.92),
                        height: 1.35,
                      ),
                    ),
                    if (entry.note.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        entry.note,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                          color: lc.onHero.withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
