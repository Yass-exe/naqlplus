import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:material_ui/material_ui.dart';

/// The whole look of the app: change a colour or a font here and every
/// screen follows.
abstract final class AppTheme {
  static const _seed = Color(0xFF1D5479);

  static final ThemeData light = _build(
    ColorScheme.fromSeed(seedColor: _seed).copyWith(
      primary: const Color(0xFF1D5479),
      onPrimary: const Color(0xFFFFFFFF),
      primaryContainer: const Color(0xFFCFE4F2),
      onPrimaryContainer: const Color(0xFF0B2B41),
      secondaryContainer: const Color(0xFFD5E6F1),
      onSecondaryContainer: const Color(0xFF143750),
      // The passenger's name, and nothing else.
      tertiary: const Color(0xFF9A4300),
      tertiaryContainer: const Color(0xFFFFD3A8),
      onTertiaryContainer: const Color(0xFF4D2800),
      surface: const Color(0xFFDCE9F1),
      surfaceContainerLowest: const Color(0xFFFFFFFF),
      surfaceContainer: const Color(0xFFE3EDF3),
      onSurface: const Color(0xFF132B3C),
      onSurfaceVariant: const Color(0xFF3D5667),
      outlineVariant: const Color(0xFFB4C8D5),
    ),
  );

  static final ThemeData dark = _build(
    ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFFA9D5F2),
      onPrimary: const Color(0xFF0A2A3F),
      primaryContainer: const Color(0xFF1F4A66),
      onPrimaryContainer: const Color(0xFFD8EDFA),
      secondaryContainer: const Color(0xFF2A4A5F),
      onSecondaryContainer: const Color(0xFFD8EDFA),
      tertiary: const Color(0xFFFFB877),
      tertiaryContainer: const Color(0xFF71431A),
      onTertiaryContainer: const Color(0xFFFFE0C2),
      surface: const Color(0xFF0B1A25),
      surfaceContainerLowest: const Color(0xFF152B3A),
      surfaceContainer: const Color(0xFF1C3444),
      onSurface: const Color(0xFFEDF5FA),
      onSurfaceVariant: const Color(0xFFBACBD7),
      outlineVariant: const Color(0xFF456070),
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    const subThemes = FlexSubThemesData(
      defaultRadius: 24,
      filledButtonRadius: 28,
      buttonMinSize: Size(64, 56),
      inputDecoratorIsFilled: true,
      inputDecoratorSchemeColor: SchemeColor.surfaceContainerLowest,
      inputDecoratorBackgroundAlpha: 178,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      inputDecoratorRadius: 24,
      inputDecoratorUnfocusedHasBorder: false,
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
      // The chosen day and the chosen order are filled, like main buttons.
      chipTheme: base.chipTheme.copyWith(
        color: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.surfaceContainerLowest.withValues(alpha: 0.7),
        ),
        checkmarkColor: scheme.onPrimary,
        side: BorderSide.none,
      ),
      dialogTheme: base.dialogTheme.copyWith(
        backgroundColor: scheme.surfaceContainerLowest,
        titleTextStyle: _headline(
          text.titleLarge,
          20,
          500,
        )?.copyWith(color: scheme.onSurface),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.onSurface,
        contentTextStyle: text.bodyLarge?.copyWith(color: scheme.surface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: scheme.surfaceContainerLowest.withValues(alpha: 0.7),
          foregroundColor: scheme.onSurface,
          selectedBackgroundColor: scheme.primary,
          selectedForegroundColor: scheme.onPrimary,
          side: BorderSide.none,
        ),
      ),
      textTheme: text.copyWith(
        displaySmall: _headline(text.displaySmall, 36, 500),
        headlineMedium: _headline(text.headlineMedium, 27, 500),
        titleLarge: _headline(text.titleLarge, 20, 500),
        titleMedium: _headline(text.titleMedium, 17, 500),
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
