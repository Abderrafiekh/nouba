import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'nouba_colors.dart';

class NoubaTheme {
  NoubaTheme._();

  static ThemeData light() {
    const scheme = ColorScheme.light(
      primary: NoubaColors.terracotta,
      onPrimary: Colors.white,
      primaryContainer: NoubaColors.clay,
      onPrimaryContainer: NoubaColors.ink,
      secondary: NoubaColors.olive,
      onSecondary: Colors.white,
      secondaryContainer: NoubaColors.clay,
      onSecondaryContainer: NoubaColors.olive,
      tertiary: NoubaColors.oliveSoft,
      surface: NoubaColors.cream,
      onSurface: NoubaColors.ink,
      onSurfaceVariant: NoubaColors.inkMuted,
      outline: NoubaColors.sand,
      outlineVariant: NoubaColors.sand,
      error: NoubaColors.noShow,
      onError: Colors.white,
    );

    final outfit = GoogleFonts.outfitTextTheme().apply(
      bodyColor: NoubaColors.ink,
      displayColor: NoubaColors.ink,
    );

    final fraunces = GoogleFonts.frauncesTextTheme().apply(
      bodyColor: NoubaColors.ink,
      displayColor: NoubaColors.ink,
    );

    final text = outfit.copyWith(
      displayLarge: fraunces.displayLarge?.copyWith(
        fontSize: 48,
        fontWeight: FontWeight.w600,
        height: 1.05,
        letterSpacing: -1.2,
        color: NoubaColors.ink,
      ),
      displayMedium: fraunces.displayMedium?.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        height: 1.1,
        letterSpacing: -0.8,
        color: NoubaColors.ink,
      ),
      displaySmall: fraunces.displaySmall?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.15,
        color: NoubaColors.ink,
      ),
      headlineLarge: fraunces.headlineLarge?.copyWith(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: NoubaColors.ink,
      ),
      headlineMedium: fraunces.headlineMedium?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.25,
        color: NoubaColors.ink,
      ),
      headlineSmall: fraunces.headlineSmall?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: NoubaColors.ink,
      ),
      titleLarge: outfit.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: NoubaColors.ink,
      ),
      titleMedium: outfit.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: NoubaColors.ink,
      ),
      bodyLarge: outfit.bodyLarge?.copyWith(
        fontSize: 16,
        height: 1.5,
        color: NoubaColors.ink,
      ),
      bodyMedium: outfit.bodyMedium?.copyWith(
        fontSize: 14,
        height: 1.45,
        color: NoubaColors.ink,
      ),
      bodySmall: outfit.bodySmall?.copyWith(
        fontSize: 12,
        height: 1.4,
        color: NoubaColors.inkMuted,
      ),
      labelLarge: outfit.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: NoubaColors.cream,
      textTheme: text,
      splashColor: NoubaColors.terracotta.withValues(alpha: 0.12),
      highlightColor: NoubaColors.terracotta.withValues(alpha: 0.08),
      dividerColor: NoubaColors.sand,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: NoubaColors.cream,
        foregroundColor: NoubaColors.ink,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: NoubaColors.cream,
        ),
        titleTextStyle: fraunces.titleLarge?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: NoubaColors.ink,
        ),
      ),
      cardTheme: CardThemeData(
        color: NoubaColors.clay,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: NoubaColors.clay,
        selectedColor: NoubaColors.terracotta,
        labelStyle: outfit.labelLarge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        side: BorderSide.none,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NoubaColors.clay,
        hintStyle: outfit.bodyMedium?.copyWith(color: NoubaColors.inkMuted),
        labelStyle: outfit.bodyMedium?.copyWith(color: NoubaColors.inkMuted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: NoubaColors.terracotta, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: NoubaColors.noShow),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: NoubaColors.cream,
        selectedItemColor: NoubaColors.terracotta,
        unselectedItemColor: NoubaColors.inkMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: TextStyle(fontSize: 12),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return NoubaColors.clay;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return NoubaColors.olive;
          }
          return NoubaColors.sand;
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: NoubaColors.terracotta,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(56),
          textStyle: outfit.labelLarge?.copyWith(fontSize: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: NoubaColors.olive,
          minimumSize: const Size.fromHeight(56),
          side: const BorderSide(color: NoubaColors.olive, width: 1.4),
          textStyle: outfit.labelLarge?.copyWith(fontSize: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: NoubaColors.terracotta,
          textStyle: outfit.labelLarge,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: NoubaColors.ink,
        contentTextStyle: outfit.bodyMedium?.copyWith(color: NoubaColors.cream),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
