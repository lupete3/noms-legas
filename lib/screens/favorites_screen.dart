import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/entry_tile.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final s = app.s;
    final lc = context.lc;
    final favs = app.favorites;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
              child: Text(
                s.t('favorites'),
                style: TextStyle(
                  fontFamily: displayFont,
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: lc.ink,
                ),
              ),
            ),
          ),
          if (favs.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border_rounded, size: 48, color: lc.line),
                    const SizedBox(height: 16),
                    Text(
                      s.t('noFavorites'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: lc.muted, fontSize: 15, height: 1.4),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverList.separated(
              itemCount: favs.length,
              itemBuilder: (context, i) => EntryTile(entry: favs[i]),
              separatorBuilder: (context, i) =>
                  Divider(height: 1, indent: 20, endIndent: 20, color: lc.line),
            ),
        ],
      ),
    );
  }
}
