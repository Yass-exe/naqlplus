import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:material_ui/material_ui.dart';

/// The whole look of the app: change a colour or a font here and every
/// screen follows.
abstract final class AppTheme {
  static const _teal = Color(0xFF0E6660);
  static const _apricot = Color(0xFFFFC58A);

  static final ThemeData light = _build(
    ColorScheme.fromSeed(seedColor: _teal).copyWith(
      primary: _teal,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFCFE8E2),
      onPrimaryContainer: const Color(0xFF06302D),
      tertiaryContainer: _apricot,
      onTertiaryContainer: const Color(0xFF4A2600),
      surface: const Color(0xFFF8F1E5),
      surfaceContainerLowest: const Color(0xFFFFFDF9),
      surfaceContainer: const Color(0xFFF0E6D5),
      onSurface: const Color(0xFF1D2B29),
      onSurfaceVariant: const Color(0xFF56615D),
      outlineVariant: const Color(0xFFDFD3BF),
    ),
  );

  static final ThemeData dark = _build(
    ColorScheme.fromSeed(
      seedColor: _teal,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFF86D3C8),
      onPrimary: const Color(0xFF053733),
      tertiaryContainer: const Color(0xFF6B3F12),
      onTertiaryContainer: const Color(0xFFFFDDBA),
      surface: const Color(0xFF14201E),
      surfaceContainerLowest: const Color(0xFF1D2B29),
      surfaceContainer: const Color(0xFF253532),
      onSurface: const Color(0xFFF2EADC),
      onSurfaceVariant: const Color(0xFFB9C2BC),
      outlineVariant: const Color(0xFF3A4B47),
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    const subThemes = FlexSubThemesData(
      defaultRadius: 18,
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
        displaySmall: _headline(text.displaySmall, 46, 700),
        headlineMedium: _headline(text.headlineMedium, 32, 600),
        titleLarge: _headline(text.titleLarge, 22, 600),
        titleMedium: _headline(text.titleMedium, 18, 500),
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
        height: 1.08,
        letterSpacing: 0,
        fontWeight: FontWeight(weight),
        fontVariations: [FontVariation('wght', weight.toDouble())],
      );
}
