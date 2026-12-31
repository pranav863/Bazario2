import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Heritage-inspired palette built around brown, cream, forest green, and antique gold.
abstract final class HeritageColors {
  static const Color brown = Color(0xFF4A2E1B);
  static const Color brownMuted = Color(0xFF6B4226);
  static const Color cream = Color(0xFFFAF3E0);
  static const Color creamSurface = Color(0xFFF3E8CE);
  static const Color creamBorder = Color(0xFFD9C398);
  static const Color green = Color(0xFF1F4D3A);
  static const Color greenLight = Color(0xFF2E6B50);
  static const Color gold = Color(0xFFC9A24B);
  static const Color goldLight = Color(0xFFE5C878);

  // Dark mode counterparts
  static const Color darkBackground = Color(0xFF16120E);
  static const Color darkSurface = Color(0xFF221B15);
  static const Color darkBorder = Color(0xFF4A3A28);
  static const Color darkGreen = Color(0xFF6BB492);
  static const Color darkGold = Color(0xFFDFB960);
  static const Color darkCream = Color(0xFFF4E9D2);
}

abstract final class AppTheme {
  static TextTheme _buildTextTheme(TextTheme base, Color bodyColor, Color displayColor) {
    final body = GoogleFonts.latoTextTheme(base).apply(
      bodyColor: bodyColor,
      displayColor: displayColor,
    );
    final display = GoogleFonts.playfairDisplayTextTheme(base);

    return body.copyWith(
      displayLarge: display.displayLarge?.copyWith(color: displayColor, fontWeight: FontWeight.w700),
      displayMedium: display.displayMedium?.copyWith(color: displayColor, fontWeight: FontWeight.w700),
      displaySmall: display.displaySmall?.copyWith(color: displayColor, fontWeight: FontWeight.w600),
      headlineLarge: display.headlineLarge?.copyWith(color: displayColor, fontWeight: FontWeight.w700),
      headlineMedium: display.headlineMedium?.copyWith(color: displayColor, fontWeight: FontWeight.w700),
      headlineSmall: display.headlineSmall?.copyWith(color: displayColor, fontWeight: FontWeight.w600),
      titleLarge: display.titleLarge?.copyWith(color: displayColor, fontWeight: FontWeight.w600),
      titleMedium: body.titleMedium?.copyWith(color: displayColor, fontWeight: FontWeight.w700, letterSpacing: 0.2),
      labelLarge: body.labelLarge?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.5),
    );
  }

  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: HeritageColors.green,
      onPrimary: HeritageColors.cream,
      primaryContainer: Color(0xFFD5E6DC),
      onPrimaryContainer: Color(0xFF0E291D),
      secondary: HeritageColors.gold,
      onSecondary: HeritageColors.brown,
      secondaryContainer: Color(0xFFF3E2B3),
      onSecondaryContainer: HeritageColors.brown,
      tertiary: HeritageColors.brownMuted,
      onTertiary: HeritageColors.cream,
      error: Color(0xFF9B2C2C),
      onError: HeritageColors.cream,
      surface: HeritageColors.creamSurface,
      onSurface: HeritageColors.brown,
      onSurfaceVariant: Color(0xFF6A533E),
      outline: HeritageColors.creamBorder,
      outlineVariant: Color(0xFFE6D6B8),
    );

    final textTheme = _buildTextTheme(
      ThemeData.light().textTheme,
      HeritageColors.brown,
      HeritageColors.brown,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: HeritageColors.cream,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: HeritageColors.cream,
        foregroundColor: HeritageColors.brown,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: HeritageColors.gold,
        centerTitle: true,
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: HeritageColors.brown,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
        iconTheme: const IconThemeData(color: HeritageColors.brown, size: 24),
      ),
      iconTheme: const IconThemeData(color: HeritageColors.brown, size: 24),
      dividerTheme: const DividerThemeData(
        color: HeritageColors.creamBorder,
        thickness: 1,
        space: 24,
      ),
      cardTheme: CardThemeData(
        color: HeritageColors.creamSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: HeritageColors.creamBorder, width: 1.1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: HeritageColors.green,
          foregroundColor: HeritageColors.cream,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: HeritageColors.gold, width: 0.9),
          ),
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w700, letterSpacing: 0.6),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: HeritageColors.gold,
          foregroundColor: HeritageColors.brown,
          elevation: 1,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w800, letterSpacing: 0.6),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: HeritageColors.brown,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          side: const BorderSide(color: HeritageColors.brownMuted, width: 1.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w700, letterSpacing: 0.5),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: HeritageColors.green,
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w700, letterSpacing: 0.4),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFFFBF0),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: HeritageColors.creamBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: HeritageColors.creamBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: HeritageColors.gold, width: 1.8),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: HeritageColors.creamSurface,
        indicatorColor: HeritageColors.gold.withValues(alpha: 0.30),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return GoogleFonts.lato(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected ? HeritageColors.green : HeritageColors.brownMuted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? HeritageColors.green : HeritageColors.brownMuted,
            size: 24,
          );
        }),
      ),
    );
  }

  static ThemeData get dark {
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: HeritageColors.darkGreen,
      onPrimary: Color(0xFF0E2017),
      primaryContainer: HeritageColors.green,
      onPrimaryContainer: HeritageColors.darkCream,
      secondary: HeritageColors.darkGold,
      onSecondary: Color(0xFF281C08),
      secondaryContainer: Color(0xFF4C3C1B),
      onSecondaryContainer: HeritageColors.goldLight,
      tertiary: Color(0xFFB58A63),
      onTertiary: HeritageColors.darkBackground,
      error: Color(0xFFE07A7A),
      onError: HeritageColors.darkBackground,
      surface: HeritageColors.darkSurface,
      onSurface: HeritageColors.darkCream,
      onSurfaceVariant: Color(0xFFCBBBA0),
      outline: HeritageColors.darkBorder,
      outlineVariant: Color(0xFF352A20),
    );

    final textTheme = _buildTextTheme(
      ThemeData.dark().textTheme,
      HeritageColors.darkCream,
      HeritageColors.goldLight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: HeritageColors.darkBackground,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: HeritageColors.darkBackground,
        foregroundColor: HeritageColors.darkCream,
        elevation: 0,
        scrolledUnderElevation: 1,
        surfaceTintColor: HeritageColors.darkGold,
        centerTitle: true,
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: HeritageColors.goldLight,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
        iconTheme: const IconThemeData(color: HeritageColors.darkGold, size: 24),
      ),
      iconTheme: const IconThemeData(color: HeritageColors.darkGold, size: 24),
      dividerTheme: const DividerThemeData(
        color: HeritageColors.darkBorder,
        thickness: 1,
        space: 24,
      ),
      cardTheme: CardThemeData(
        color: HeritageColors.darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: HeritageColors.darkBorder, width: 1.1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: HeritageColors.darkGreen,
          foregroundColor: HeritageColors.darkBackground,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: HeritageColors.darkGold, width: 0.9),
          ),
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w800, letterSpacing: 0.6),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: HeritageColors.darkGold,
          foregroundColor: HeritageColors.darkBackground,
          elevation: 1,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w800, letterSpacing: 0.6),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: HeritageColors.goldLight,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          side: const BorderSide(color: HeritageColors.darkGold, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w700, letterSpacing: 0.5),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: HeritageColors.darkGold,
          textStyle: GoogleFonts.lato(fontWeight: FontWeight.w700, letterSpacing: 0.4),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF1C1611),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: HeritageColors.darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: HeritageColors.darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: HeritageColors.darkGold, width: 1.8),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: HeritageColors.darkSurface,
        indicatorColor: HeritageColors.darkGold.withValues(alpha: 0.22),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return GoogleFonts.lato(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected ? HeritageColors.darkGold : const Color(0xFFB3A189),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? HeritageColors.darkGold : const Color(0xFFB3A189),
            size: 24,
          );
        }),
      ),
    );
  }
}
