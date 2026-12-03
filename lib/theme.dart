import 'package:flutter/material.dart';

/// Palette inspirée des matières de l'art lega : ivoire, kaolin, bois brun,
/// ocre et terre cuite.
class LegaColors extends ThemeExtension<LegaColors> {
  const LegaColors({
    required this.ink,
    required this.muted,
    required this.paper,
    required this.card,
    required this.line,
    required this.accent,
    required this.accentSoft,
    required this.pending,
    required this.hero,
    required this.onHero,
  });

  final Color ink;
  final Color muted;
  final Color paper;
  final Color card;
  final Color line;
  final Color accent;
  final Color accentSoft;
  final Color pending;
  final Color hero;
  final Color onHero;

  static const light = LegaColors(
    ink: Color(0xFF2A1E17),
    muted: Color(0xFF6F6052),
    paper: Color(0xFFF6F0E6),
    card: Color(0xFFFFFCF6),
    line: Color(0xFFE4D8C6),
    accent: Color(0xFFA4521C),
    accentSoft: Color(0xFFF1DFCB),
    pending: Color(0xFFD9822B),
    hero: Color(0xFF2A1E17),
    onHero: Color(0xFFF6EBDD),
  );

  static const dark = LegaColors(
    ink: Color(0xFFF1E8DC),
    muted: Color(0xFFB3A595),
    paper: Color(0xFF16100C),
    card: Color(0xFF221914),
    line: Color(0xFF3A2D24),
    accent: Color(0xFFE09A57),
    accentSoft: Color(0xFF3B2A1D),
    pending: Color(0xFFE9A15A),
    hero: Color(0xFF2B1F18),
    onHero: Color(0xFFF6EBDD),
  );

  @override
  LegaColors copyWith() => this;

  @override
  LegaColors lerp(ThemeExtension<LegaColors>? other, double t) =>
      (other is LegaColors && t > 0.5) ? other : this;
}

extension LegaThemeX on BuildContext {
  LegaColors get lc => Theme.of(this).extension<LegaColors>()!;
}

ThemeData buildTheme(Brightness brightness) {
  final c = brightness == Brightness.dark ? LegaColors.dark : LegaColors.light;
  final scheme = ColorScheme.fromSeed(
    seedColor: c.accent,
    brightness: brightness,
  ).copyWith(
    primary: c.accent,
    surface: c.paper,
    onSurface: c.ink,
  );
  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: c.paper,
    fontFamily: 'Inter',
    extensions: [c],
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: c.ink, displayColor: c.ink),
    appBarTheme: AppBarTheme(
      backgroundColor: c.paper,
      foregroundColor: c.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: c.card,
      indicatorColor: c.accentSoft,
      surfaceTintColor: Colors.transparent,
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: c.ink),
      ),
    ),
    dividerColor: c.line,
    splashFactory: InkSparkle.splashFactory,
  );
}

const displayFont = 'Fraunces';

/// Motif « cercle-point », très présent sur les ivoires et figurines lega.
/// Dessin original et géométrique, utilisé en décor discret.
class CircleDotPainter extends CustomPainter {
  CircleDotPainter({required this.color, this.spacing = 34, this.radius = 7});

  final Color color;
  final double spacing;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final ring = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final dot = Paint()..color = color;
    var row = 0;
    for (double y = spacing / 2; y < size.height + spacing; y += spacing * 0.86) {
      final offset = row.isOdd ? spacing / 2 : 0.0;
      for (double x = offset; x < size.width + spacing; x += spacing) {
        canvas.drawCircle(Offset(x, y), radius, ring);
        canvas.drawCircle(Offset(x, y), radius * 0.28, dot);
      }
      row++;
    }
  }

  @override
  bool shouldRepaint(CircleDotPainter old) => old.color != color;
}

/// Un seul motif « cercle et point », centré : la petite marque Kilega.
class LegaMarkPainter extends CustomPainter {
  LegaMarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 1;
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
    canvas.drawCircle(center, radius * 0.32, Paint()..color = color);
  }

  @override
  bool shouldRepaint(LegaMarkPainter old) => old.color != color;
}
