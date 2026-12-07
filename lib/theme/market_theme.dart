import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// ชุดสีและธีม Material 3 สำหรับเว็บไซต์เกม «ตลาดอาถรรพ์ (Tiny night market 3D)»
class MarketColors {
  MarketColors._();

  // ชุดสีหลัก (ประมาณการจากการสังเกตเฟรมวิดีโอ promo2_h_th.mp4)
  static const Color background = Color(0xFF0B1B26); // Midnight Market Teal-Navy
  static const Color surface = Color(0xFF12263A); // Deep Night Indigo
  static const Color elevatedSurface = Color(0xFF1A354B); // Temple Slate
  static const Color primaryAccent = Color(0xFFF5A623); // Warm Lantern Amber
  static const Color secondaryHighlight = Color(0xFFFFD166); // Golden Yantra Glow
  static const Color atmosphericAccent = Color(0xFF38B2AC); // Moonlit Turquoise Mist
  static const Color spiritAccent = Color(0xFF4ADE80); // Ectoplasm Spirit Green
  static const Color bossAccent = Color(0xFFDC2626); // Crimson Storm Red
  static const Color primaryText = Color(0xFFF4EFE6);
  static const Color secondaryText = Color(0xFFA8BDC9);
  static const Color borderSubtle = Color(0x33F5A623);
}

class MarketTheme {
  MarketTheme._();

  static const double maxContentWidth = 1200;
  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 1024;

  static ThemeData buildTheme({bool useGoogleFonts = true}) {
    const ColorScheme colorScheme = ColorScheme.dark(
      primary: MarketColors.primaryAccent,
      onPrimary: Color(0xFF1A1205),
      secondary: MarketColors.secondaryHighlight,
      onSecondary: Color(0xFF1A1205),
      tertiary: MarketColors.atmosphericAccent,
      onTertiary: Color(0xFF051A19),
      error: MarketColors.bossAccent,
      onError: MarketColors.primaryText,
      surface: MarketColors.surface,
      onSurface: MarketColors.primaryText,
      surfaceContainerHighest: MarketColors.elevatedSurface,
      outline: MarketColors.borderSubtle,
    );

    final TextTheme baseTextTheme = ThemeData.dark(useMaterial3: true).textTheme;
    final TextTheme bodyFontTheme = useGoogleFonts
        ? GoogleFonts.notoSansThaiTextTheme(baseTextTheme)
        : baseTextTheme;

    TextStyle headingStyle(TextStyle? base, double size, FontWeight weight) {
      final TextStyle style = (base ?? const TextStyle()).copyWith(
        fontSize: size,
        fontWeight: weight,
        color: MarketColors.primaryText,
        height: 1.35,
      );
      return useGoogleFonts ? GoogleFonts.kanit(textStyle: style) : style;
    }

    TextStyle bodyStyle(
      TextStyle? base,
      double size, {
      FontWeight weight = FontWeight.w400,
      Color color = MarketColors.primaryText,
      double height = 1.6,
    }) {
      return (base ?? const TextStyle()).copyWith(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );
    }

    final TextTheme textTheme = bodyFontTheme.copyWith(
      displayLarge: headingStyle(bodyFontTheme.displayLarge, 52, FontWeight.w700),
      displayMedium: headingStyle(bodyFontTheme.displayMedium, 40, FontWeight.w700),
      displaySmall: headingStyle(bodyFontTheme.displaySmall, 32, FontWeight.w600),
      headlineLarge: headingStyle(bodyFontTheme.headlineLarge, 30, FontWeight.w700),
      headlineMedium: headingStyle(bodyFontTheme.headlineMedium, 24, FontWeight.w600),
      headlineSmall: headingStyle(bodyFontTheme.headlineSmall, 20, FontWeight.w600),
      titleLarge: headingStyle(bodyFontTheme.titleLarge, 18, FontWeight.w600),
      titleMedium: bodyStyle(
        bodyFontTheme.titleMedium,
        16,
        weight: FontWeight.w600,
        height: 1.5,
      ),
      titleSmall: bodyStyle(
        bodyFontTheme.titleSmall,
        14,
        weight: FontWeight.w600,
        color: MarketColors.secondaryHighlight,
        height: 1.5,
      ),
      bodyLarge: bodyStyle(bodyFontTheme.bodyLarge, 16, height: 1.65),
      bodyMedium: bodyStyle(
        bodyFontTheme.bodyMedium,
        15,
        color: MarketColors.secondaryText,
        height: 1.6,
      ),
      bodySmall: bodyStyle(
        bodyFontTheme.bodySmall,
        13,
        color: MarketColors.secondaryText,
        height: 1.55,
      ),
      labelLarge: bodyStyle(
        bodyFontTheme.labelLarge,
        15,
        weight: FontWeight.w600,
        height: 1.4,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: MarketColors.background,
      textTheme: textTheme,
      cardTheme: CardThemeData(
        color: MarketColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0x2E38B2AC)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: MarketColors.elevatedSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: MarketColors.primaryText,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: MarketColors.primaryAccent),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0x26A8BDC9),
        thickness: 1,
      ),
    );
  }
}
