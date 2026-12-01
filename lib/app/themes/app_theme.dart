import 'package:flutter/material.dart';
import 'package:monmedia/app/components/app_field.dart';
import 'package:monmedia/app/constants/index.dart';

class GPTheme {
  static TextTheme lightTextTheme = const TextTheme();

  // ── Charte Monmedia ─────────────────────────────────────────────────────
  // Marine #303880 (primaire), cyan #00A8F0 (accent), dégradé du logo
  // rose -> violet -> bleu -> cyan. Blowmusic garde son rouge #F80030.
  static Color primaryColor = const Color(0xFF303880);
  static Color secondaryColor = const Color(0x55303880);
  static Color accentColor = const Color(0xFF00A8F0);
  static Color blowmusicColor = const Color(0xFFF80030);

  static const List<Color> brandGradientColors = [
    Color(0xFFE6108C),
    Color(0xFF6A1FB5),
    Color(0xFF1E3BD0),
    Color(0xFF00E0F0),
  ];
  static const LinearGradient brandGradient = LinearGradient(
    colors: brandGradientColors,
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // ── Sections du shell Monmedia : 0 = Média, 1 = Blowmusic ───────────────
  /// Couleur d'accent (appbar/bottombar/drawer) pour l'index de section.
  static Color colorForSection(int index) =>
      index == 1 ? blowmusicColor : primaryColor;

  static Color colorAdjustedForSection(int index) => colorForSection(index);

  /// Couleur lisible sur surface claire pour la section active.
  static Color contentColorForSection(int index) => colorForSection(index);

  /// Logo (appbar + sidebar) pour l'index de section donné.
  static String logoForSection(int index) =>
      index == 1 ? LOGO_BLOWMUSIC_NAV : LOGO_NAV;

  static TextTheme darkTextTheme = const TextTheme();

  static ThemeData light() {
    return ThemeData(
      // Loader par défaut : plus la couleur Flutter bleu-violet (seed Material).
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primaryColor,
        circularTrackColor: Colors.transparent,
      ),
      fontFamily: 'gotham_book',
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          // Set the predictive back transitions for Android.
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
        },
      ),
      scaffoldBackgroundColor: Colors.white,
      primaryColor: primaryColor,
      brightness: Brightness.light, // Crucial
      cardColor: Colors.white,
      dividerColor: Colors.grey.shade200,
      hintColor: Colors.grey.shade600,
      cardTheme: CardThemeData(
        color: primaryColor,
        surfaceTintColor: Colors.white,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.black),
        bodyMedium: TextStyle(color: Colors.black87),
      ),
      appBarTheme: const AppBarTheme(
        iconTheme: IconThemeData(color: Colors.white, size: 25),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        type: BottomNavigationBarType.shifting,
      ),
      drawerTheme: const DrawerThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(0),
            bottomRight: Radius.circular(0),
          ),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => Colors.transparent,
        ),
        checkColor: WidgetStateProperty.all(Colors.black),
        side: WidgetStateBorderSide.resolveWith(
          (states) => const BorderSide(color: Colors.white, width: 1),
        ),
        shape: const RoundedRectangleBorder(
          side: BorderSide(
            color: Colors.white,
            width: 1,
            style: BorderStyle.solid,
          ),
        ),
      ),
      inputDecorationTheme: AppFieldStyle.theme,
    );
  }

  static ThemeData dark() {
    return ThemeData(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
        },
      ),
      scaffoldBackgroundColor: Colors.black,
      // Loader par défaut : plus la couleur Flutter bleu-violet (seed Material).
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: Colors.white,
        circularTrackColor: Colors.transparent,
      ),
      fontFamily: 'gotham_book',
      primaryColor: Colors.white,
      brightness: Brightness.dark, // Crucial
      cardColor: const Color(0xFF1A1A1A),
      dividerColor: Colors.white10,
      hintColor: Colors.white70,
      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: primaryColor,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white70),
      ),
      appBarTheme: const AppBarTheme(
        iconTheme: IconThemeData(color: Colors.white, size: 25),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        type: BottomNavigationBarType.shifting,
      ),
      drawerTheme: const DrawerThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(0),
            bottomRight: Radius.circular(0),
          ),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => Colors.transparent,
        ),
        checkColor: WidgetStateProperty.all(Colors.black),
        side: WidgetStateBorderSide.resolveWith(
          (states) => const BorderSide(color: Colors.white, width: 1),
        ),
        shape: const RoundedRectangleBorder(
          side: BorderSide(
            color: Colors.white,
            width: 1,
            style: BorderStyle.solid,
          ),
        ),
      ),
      inputDecorationTheme: AppFieldStyle.theme,
    );
  }
}