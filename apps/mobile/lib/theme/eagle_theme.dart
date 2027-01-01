import 'dart:ui';

import 'package:flutter/material.dart';

@immutable
class EagleTheme extends ThemeExtension<EagleTheme> {
  const EagleTheme({
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.textPrimary,
    required this.textSecondary,
    required this.outline,
    required this.accent,
    required this.onAccent,
    required this.inverse,
    required this.onInverse,
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
    required this.cardRadius,
    required this.heroRadius,
    required this.inputRadius,
    required this.pillRadius,
    required this.space4,
    required this.space8,
    required this.space12,
    required this.space16,
    required this.space24,
    required this.space32,
    required this.cardShadow,
  });

  final Color background;
  final Color surface;
  final Color surfaceAlt;
  final Color textPrimary;
  final Color textSecondary;
  final Color outline;
  final Color accent;
  final Color onAccent;
  final Color inverse;
  final Color onInverse;
  final Color success;
  final Color warning;
  final Color danger;
  final Color info;

  final double cardRadius;
  final double heroRadius;
  final double inputRadius;
  final double pillRadius;

  final double space4;
  final double space8;
  final double space12;
  final double space16;
  final double space24;
  final double space32;

  final List<BoxShadow> cardShadow;

  static const EagleTheme light = EagleTheme(
    background: Color(0xFFF2F3EF),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFE8EAE3),
    textPrimary: Color(0xFF14150F),
    textSecondary: Color(0xFF55594D),
    outline: Color(0xFF7C8072),
    accent: Color(0xFFC6F135),
    onAccent: Color(0xFF14150F),
    inverse: Color(0xFF14150F),
    onInverse: Color(0xFFF4F6EE),
    success: Color(0xFF1C7040),
    warning: Color(0xFF8A5A00),
    danger: Color(0xFFB3261E),
    info: Color(0xFF275EA8),
    cardRadius: 24,
    heroRadius: 28,
    inputRadius: 16,
    pillRadius: 999,
    space4: 4,
    space8: 8,
    space12: 12,
    space16: 16,
    space24: 24,
    space32: 32,
    cardShadow: [
      BoxShadow(
        color: Color(0x0F000000),
        blurRadius: 16,
        offset: Offset(0, 4),
      ),
    ],
  );

  static const EagleTheme dark = EagleTheme(
    background: Color(0xFF0C0D0B),
    surface: Color(0xFF181A16),
    surfaceAlt: Color(0xFF23261F),
    textPrimary: Color(0xFFF4F6EE),
    textSecondary: Color(0xFFA9AE9F),
    outline: Color(0xFF71766A),
    accent: Color(0xFFC6F135),
    onAccent: Color(0xFF14150F),
    inverse: Color(0xFF23261F),
    onInverse: Color(0xFFF4F6EE),
    success: Color(0xFF5FD38D),
    warning: Color(0xFFF2B84B),
    danger: Color(0xFFFF8A80),
    info: Color(0xFF8AB8FF),
    cardRadius: 24,
    heroRadius: 28,
    inputRadius: 16,
    pillRadius: 999,
    space4: 4,
    space8: 8,
    space12: 12,
    space16: 16,
    space24: 24,
    space32: 32,
    cardShadow: [],
  );

  @override
  EagleTheme copyWith({
    Color? background,
    Color? surface,
    Color? surfaceAlt,
    Color? textPrimary,
    Color? textSecondary,
    Color? outline,
    Color? accent,
    Color? onAccent,
    Color? inverse,
    Color? onInverse,
    Color? success,
    Color? warning,
    Color? danger,
    Color? info,
  }) {
    return EagleTheme(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      outline: outline ?? this.outline,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      inverse: inverse ?? this.inverse,
      onInverse: onInverse ?? this.onInverse,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      info: info ?? this.info,
      cardRadius: cardRadius,
      heroRadius: heroRadius,
      inputRadius: inputRadius,
      pillRadius: pillRadius,
      space4: space4,
      space8: space8,
      space12: space12,
      space16: space16,
      space24: space24,
      space32: space32,
      cardShadow: cardShadow,
    );
  }

  @override
  EagleTheme lerp(covariant ThemeExtension<EagleTheme>? other, double t) {
    if (other is! EagleTheme) return this;
    return EagleTheme(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      inverse: Color.lerp(inverse, other.inverse, t)!,
      onInverse: Color.lerp(onInverse, other.onInverse, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      info: Color.lerp(info, other.info, t)!,
      cardRadius: lerpDouble(cardRadius, other.cardRadius, t)!,
      heroRadius: lerpDouble(heroRadius, other.heroRadius, t)!,
      inputRadius: lerpDouble(inputRadius, other.inputRadius, t)!,
      pillRadius: lerpDouble(pillRadius, other.pillRadius, t)!,
      space4: lerpDouble(space4, other.space4, t)!,
      space8: lerpDouble(space8, other.space8, t)!,
      space12: lerpDouble(space12, other.space12, t)!,
      space16: lerpDouble(space16, other.space16, t)!,
      space24: lerpDouble(space24, other.space24, t)!,
      space32: lerpDouble(space32, other.space32, t)!,
      cardShadow: t < 0.5 ? cardShadow : other.cardShadow,
    );
  }
}

extension EagleThemeContext on BuildContext {
  EagleTheme get eagle => Theme.of(this).extension<EagleTheme>()!;
}

ThemeData buildEagleThemeData(EagleTheme tokens, Brightness brightness) {
  final colorScheme = ColorScheme(
    brightness: brightness,
    primary: tokens.accent,
    onPrimary: tokens.onAccent,
    secondary: tokens.inverse,
    onSecondary: tokens.onInverse,
    error: tokens.danger,
    onError: tokens.onInverse,
    surface: tokens.surface,
    onSurface: tokens.textPrimary,
    outline: tokens.outline,
  );

  final textTheme = TextTheme(
    displaySmall: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 44,
      fontWeight: FontWeight.w800,
      color: tokens.textPrimary,
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    headlineMedium: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: tokens.textPrimary,
    ),
    titleMedium: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: tokens.textPrimary,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: tokens.textPrimary,
    ),
    bodySmall: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: tokens.textSecondary,
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    fontFamily: 'Manrope',
    scaffoldBackgroundColor: tokens.background,
    colorScheme: colorScheme,
    textTheme: textTheme,
    extensions: [tokens],
  );
}
