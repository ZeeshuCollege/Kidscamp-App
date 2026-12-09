import 'package:flutter/material.dart';

class KidsCampColors {
  static const Color pink = Color(0xFFFF3F6C);
  static const Color pinkCta = Color(0xFFFF3E6C);
  static const Color orangeGradientEnd = Color(0xFFFF5722);
  static const Color textPrimary = Color(0xFF282C3F);
  static const Color textSecondary = Color(0xFF535766);
  static const Color textMuted = Color(0xFF7E818C);
  static const Color textLight = Color(0xFF94969F);
  static const Color textFooter = Color(0xFF696B79);
  static const Color discountOrange = Color(0xFFFF905A);
  static const Color ratingTeal = Color(0xFF14958F);
  static const Color successGreen = Color(0xFF03A685);
  static const Color linkBlue = Color(0xFF526CD0);
  static const Color border = Color(0xFFEAEAEC);
  static const Color borderSoft = Color(0xFFEDEBEF);
  static const Color borderInput = Color(0xFFD4D5D9);
  static const Color borderSize = Color(0xFFBFC0C6);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color surfaceInput = Color(0xFFF5F5F6);
  static const Color surfaceFooter = Color(0xFFFAFBFC);
  static const Color couponGradStart = Color(0xFFFDE3F3);
  static const Color couponGradEnd = Color(0xFFFEF9E5);
  static const Color couponDark = Color(0xFF3E4152);
}

class KidsCampButtons {
  static ButtonStyle pink({
    double radius = 4,
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(vertical: 14),
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: KidsCampColors.pinkCta,
      disabledBackgroundColor: KidsCampColors.pinkCta.withValues(alpha: 0.6),
      foregroundColor: Colors.white,
      elevation: 0,
      padding: padding,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  static ButtonStyle outline({
    Color borderColor = KidsCampColors.borderInput,
    Color foregroundColor = KidsCampColors.textPrimary,
    double radius = 4,
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(vertical: 14),
  }) {
    return OutlinedButton.styleFrom(
      foregroundColor: foregroundColor,
      backgroundColor: KidsCampColors.surfaceWhite,
      side: BorderSide(color: borderColor),
      padding: padding,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

class KidsCampTheme {
  static ThemeData build() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: KidsCampColors.surfaceWhite,
      colorScheme: ColorScheme.fromSeed(
        seedColor: KidsCampColors.pink,
        primary: KidsCampColors.pink,
        surface: KidsCampColors.surfaceWhite,
        onSurface: KidsCampColors.textPrimary,
      ),
      fontFamilyFallback: const <String>[
        'Assistant',
        'Roboto',
        'SF Pro Text',
        'Helvetica Neue',
        'sans-serif',
      ],
      appBarTheme: const AppBarTheme(
        backgroundColor: KidsCampColors.surfaceWhite,
        foregroundColor: KidsCampColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 2,
      ),
      dividerColor: KidsCampColors.border,
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return KidsCampColors.pink;
          }
          return null;
        }),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return KidsCampColors.pink;
          }
          return KidsCampColors.textMuted;
        }),
      ),
    );
  }
}
