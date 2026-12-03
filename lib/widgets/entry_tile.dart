import 'package:flutter/material.dart';

import '../data/entry.dart';
import '../screens/entry_screen.dart';
import '../state/app_state.dart';
import '../theme.dart';

/// Ligne de liste : le mot kilega et sa traduction dans la langue choisie.
class EntryTile extends StatelessWidget {
  const EntryTile({super.key, required this.entry});
  final Entry entry;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final lc = context.lc;
    final lang = app.lang;
    final primary = entry.translation(lang).isNotEmpty ? entry.translation(lang) : entry.fr;
    final secondLang = app.translationOrder[1];
    final secondary = entry.translation(secondLang);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => openEntry(context, entry),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 12, 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.kilega,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: displayFont,
                        fontSize: entry.isExpression ? 17 : 20,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                        color: lc.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (entry.isAuto(lang)) ...[
                          PendingDot(color: lc.pending),
                          const SizedBox(width: 6),
                        ],
                        Expanded(
                          child: Text(
                            primary,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 15, color: lc.ink, height: 1.3),
                          ),
                        ),
                      ],
                    ),
                    if (secondary.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        secondary,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: lc.muted),
                      ),
                    ],
                  ],
                ),
              ),
              if (app.isFavorite(entry))
                Padding(
                  padding: const EdgeInsets.only(left: 8, top: 4),
                  child: Icon(Icons.favorite_rounded, size: 18, color: lc.accent),
                ),
              Padding(
                padding: const EdgeInsets.only(left: 4, top: 2),
                child: Icon(Icons.chevron_right_rounded, color: lc.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PendingDot extends StatelessWidget {
  const PendingDot({super.key, required this.color, this.size = 7});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      );
}

void openEntry(BuildContext context, Entry entry) {
  FocusScope.of(context).unfocus();
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => EntryScreen(entry: entry)),
  );
}
