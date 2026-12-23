import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:material_ui/material_ui.dart';

/// The whole look of the app: change a colour or a font here and every
/// screen follows.
abstract final class AppTheme {
  static const _seed = Color(0xFF111111);

  static final ThemeData light = _build(
    ColorScheme.fromSeed(seedColor: _seed).copyWith(
      primary: const Color(0xFF111111),
      onPrimary: const Color(0xFFFFFFFF),
      primaryContainer: const Color(0xFF111111),
      onPrimaryContainer: const Color(0xFFFFFFFF),
      secondaryContainer: const Color(0xFFE2E2E0),
      onSecondaryContainer: const Color(0xFF111111),
      tertiaryContainer: const Color(0xFF111111),
      onTertiaryContainer: const Color(0xFFFFFFFF),
      surface: const Color(0xFFEFEFED),
      surfaceContainerLowest: const Color(0xFFFFFFFF),
      surfaceContainer: const Color(0xFFE4E4E2),
      onSurface: const Color(0xFF111111),
      onSurfaceVariant: const Color(0xFF5C5C5A),
      outlineVariant: const Color(0xFFCFCFCC),
    ),
  );

  static final ThemeData dark = _build(
    ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFFF5F5F3),
      onPrimary: const Color(0xFF111111),
      primaryContainer: const Color(0xFFF5F5F3),
      onPrimaryContainer: const Color(0xFF111111),
      secondaryContainer: const Color(0xFF333332),
      onSecondaryContainer: const Color(0xFFF5F5F3),
      tertiaryContainer: const Color(0xFFF5F5F3),
      onTertiaryContainer: const Color(0xFF111111),
      surface: const Color(0xFF0D0D0D),
      surfaceContainerLowest: const Color(0xFF1C1C1C),
      surfaceContainer: const Color(0xFF292929),
      onSurface: const Color(0xFFF5F5F3),
      onSurfaceVariant: const Color(0xFFABABA8),
      outlineVariant: const Color(0xFF3D3D3C),
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    const subThemes = FlexSubThemesData(
      defaultRadius: 10,
      filledButtonRadius: 10,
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
        displaySmall: _headline(text.displaySmall, 40, 300),
        headlineMedium: _headline(text.headlineMedium, 28, 400),
        titleLarge: _headline(text.titleLarge, 20, 500),
        titleMedium: _headline(text.titleMedium, 16, 500),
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
