import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:material_ui/material_ui.dart';

/// The whole look of the app: change a colour or a font here and every
/// screen follows.
abstract final class AppTheme {
  static const _seed = Color(0xFF2447E6);

  static final ThemeData light = _build(
    ColorScheme.fromSeed(seedColor: _seed).copyWith(
      primary: const Color(0xFF2447E6),
      onPrimary: const Color(0xFFFFFFFF),
      primaryContainer: const Color(0xFF151515),
      onPrimaryContainer: const Color(0xFFFFFFFF),
      secondaryContainer: const Color(0xFFE4E5E8),
      onSecondaryContainer: const Color(0xFF151515),
      tertiaryContainer: const Color(0xFF151515),
      onTertiaryContainer: const Color(0xFFFFFFFF),
      surface: const Color(0xFFE9EAEC),
      surfaceContainerLowest: const Color(0xFFFFFFFF),
      surfaceContainer: const Color(0xFFE2E3E6),
      onSurface: const Color(0xFF151515),
      onSurfaceVariant: const Color(0xFF53565C),
      outlineVariant: const Color(0xFFC8CACF),
    ),
  );

  static final ThemeData dark = _build(
    ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFF9DB0FF),
      onPrimary: const Color(0xFF0A1A66),
      primaryContainer: const Color(0xFFF3F3F3),
      onPrimaryContainer: const Color(0xFF151515),
      secondaryContainer: const Color(0xFF34363B),
      onSecondaryContainer: const Color(0xFFF3F3F3),
      tertiaryContainer: const Color(0xFFF3F3F3),
      onTertiaryContainer: const Color(0xFF151515),
      surface: const Color(0xFF101113),
      surfaceContainerLowest: const Color(0xFF1D1F22),
      surfaceContainer: const Color(0xFF292B30),
      onSurface: const Color(0xFFF3F3F3),
      onSurfaceVariant: const Color(0xFFB4B7BE),
      outlineVariant: const Color(0xFF44474E),
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    const subThemes = FlexSubThemesData(
      defaultRadius: 20,
      filledButtonRadius: 16,
      buttonMinSize: Size(64, 56),
    );
    final base = scheme.brightness == Brightness.light
        ? FlexThemeData.light(
            colorScheme: scheme,
            scaffoldBackground: scheme.surface,
            subThemesData: subThemes,
            fontFamily: 'IBMPlexSansArabic',
          )
        : FlexThemeData.dark(
            colorScheme: scheme,
            scaffoldBackground: scheme.surface,
            subThemesData: subThemes,
            fontFamily: 'IBMPlexSansArabic',
          );
    final text = base.textTheme;
    return base.copyWith(
      textTheme: text.copyWith(
        displaySmall: _headline(text.displaySmall, 30, 600),
        headlineMedium: _headline(text.headlineMedium, 22, 600),
        titleLarge: _headline(text.titleLarge, 17, 600),
        titleMedium: _headline(text.titleMedium, 15, 500),
        bodyLarge: text.bodyLarge?.copyWith(
          fontSize: 16,
          height: 1.5,
          letterSpacing: 0,
        ),
        bodyMedium: text.bodyMedium?.copyWith(
          fontSize: 14.5,
          height: 1.45,
          letterSpacing: 0,
        ),
        labelLarge: text.labelLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static TextStyle? _headline(TextStyle? style, double size, int weight) =>
      style?.copyWith(
        fontFamily: 'Alexandria',
        fontSize: size,
        height: 1.2,
        letterSpacing: 0,
        fontWeight: FontWeight(weight),
        fontVariations: [FontVariation('wght', weight.toDouble())],
      );
}
