import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.accent,
    required this.accentLight,
    required this.accentSoft,
    required this.onAccent,
    required this.background,
    required this.surfaceLow,
    required this.surface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.stoke,
    required this.borderSubtle,
    required this.error,
    required this.logo,
  });

  final Color accent;
  final Color accentLight;
  final Color accentSoft;
  final Color onAccent;
  final Color background;
  final Color surfaceLow;
  final Color surface;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color stoke;
  final Color borderSubtle;
  final Color error;
  final String logo;

  static const dark = AppColors(
    accent: Color(0xFF7B1B38),
    accentLight: Color(0xACFCFBFC),
    accentSoft: Color(0x337B1B38),
    onAccent: Color(0xFFF4F4F4),
    background: Color(0xFF121212),
    surfaceLow: Color(0xFF1A1A1A),
    surface: Color(0xFF242424),
    textPrimary: Color(0xFFF4F4F4),
    textSecondary: Color(0xFFB8B8B8),
    textMuted: Color(0xFF828282),
    stoke: Color(0xFF444444),
    borderSubtle: Color(0xFF2E2E2E),
    error: Color(0xFFD96868),
    logo: 'assets/images/app/rivano-logo-blanc.svg',
  );

  static const light = AppColors(
    accent: Color(0xFF7B1B38),
    accentLight: Color(0xD97B1B38),
    accentSoft: Color(0x1F7B1B38),
    onAccent: Color(0xFFFFFFFF),
    background: Color(0xFFEFEFF3),
    surfaceLow: Color(0xFFF7F7F9),
    surface: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF141414),
    textSecondary: Color(0xFF5E5E66),
    textMuted: Color(0xFF8E8E96),
    stoke: Color(0xFFD4D4DB),
    borderSubtle: Color(0xFFE3E3E8),
    error: Color(0xFFC64545),
    logo: 'assets/images/app/rivano-logo-noir.svg',
  );

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return t < 0.5 ? this : other;
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}

class AppFonts {
  static const title = GoogleFonts.sora;

  static const body = GoogleFonts.inter;
}

ThemeData buildTheme(AppColors colors, Brightness brightness) {
  final base = ThemeData(brightness: brightness);
  return ThemeData(
    brightness: brightness,
    textTheme: GoogleFonts.manropeTextTheme(base.textTheme),
    scaffoldBackgroundColor: colors.background,
    canvasColor: colors.surfaceLow,
    dividerColor: colors.borderSubtle,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: colors.accent,
      onPrimary: colors.onAccent,
      secondary: colors.accent,
      onSecondary: colors.onAccent,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      onSurfaceVariant: colors.textSecondary,
      surfaceContainerLow: colors.surfaceLow,
      outline: colors.stoke,
      outlineVariant: colors.borderSubtle,
      error: colors.error,
      onError: colors.onAccent,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: colors.accentLight,
      selectionColor: colors.accentSoft,
      selectionHandleColor: colors.accentLight,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.surface,
      modalBackgroundColor: colors.surface,
    ),
    extensions: [colors],
  );
}

final darkTheme = buildTheme(AppColors.dark, Brightness.dark);

final lightTheme = buildTheme(AppColors.light, Brightness.light);
