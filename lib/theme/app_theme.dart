import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

class AppRadius {
  static const double sm = 16;
  static const double md = 24;
  static const double lg = 28;
  static const double pill = 999;
}

class AppText {
  static const display = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    color: ink,
    height: 1.1,
  );
  static const pageTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    color: ink,
    height: 1.2,
  );
  static const title = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w800,
    color: ink,
  );
  static const body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: ink,
    height: 1.4,
  );
  static const bodySmall = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: Color(0xA61E2A18),
  ); // ink 65%
  static const label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: ink,
  );
}


ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    fontFamily: GoogleFonts.plusJakartaSans().fontFamily, 

    colorScheme: ColorScheme.fromSeed(
      seedColor: forest,
      primary: forest,
      surface: cream,
    ),
    scaffoldBackgroundColor: cream,
  );

  return base.copyWith(
    appBarTheme: const AppBarTheme(
      backgroundColor: cream,
      foregroundColor: ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: AppText.title,
    ),

    // 主要按钮（FilledButton）
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: forest,
        foregroundColor: Colors.white,
        minimumSize: const Size(64, 48),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        shape: const StadiumBorder(), // 胶囊形
        textStyle: AppText.title.copyWith(fontSize: 15),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: ink,
        minimumSize: const Size(64, 48),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        shape: const StadiumBorder(),
        side: const BorderSide(color: mist, width: 1.5),
        textStyle: AppText.title.copyWith(fontSize: 15),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: forest,
        textStyle: AppText.title.copyWith(fontSize: 15),
      ),
    ),

    chipTheme: ChipThemeData(
      backgroundColor: mist,
      selectedColor: forest,
      labelStyle: AppText.label,
      secondaryLabelStyle: AppText.label.copyWith(color: Colors.white),
      side: BorderSide.none,
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      showCheckmark: false,
    ),

    // 输入框
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      labelStyle: AppText.bodySmall,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: const BorderSide(color: forest, width: 2),
      ),
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: cream,
      indicatorColor: Colors.transparent,
      labelTextStyle: const WidgetStatePropertyAll(AppText.label),
    ),

    // 底部弹出面板（贝壳面板）
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: cream,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: cream,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      titleTextStyle: AppText.title,
      contentTextStyle: AppText.body,
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: ink,
      contentTextStyle: AppText.body.copyWith(color: Colors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
    ),

    dividerTheme: const DividerThemeData(color: mist, thickness: 1),
  );
}
