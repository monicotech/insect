import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Unified Design System for Insect ID App
/// This file contains all design tokens, colors, typography, and theme configurations
/// to ensure consistency across all screens.

class AppTheme {
  // Private constructor to prevent instantiation
  AppTheme._();

  // ==================== COLOR PALETTE ====================
  // Warm beige/cream palette inspired by the UI design

  /// Primary Colors - Green theme #8ABB6C
  static const Color primary = Color(0xFF8ABB6C); // Main green color
  static const Color primaryLight = Color(0xFFA3C785); // Light green
  static const Color primaryAccent = Color(0xFF8ABB6C); // Rich green
  static const Color primaryDark = Color(0xFF7AA85C); // Deep green

  /// Modern accent colors for better visual hierarchy
  static const Color accent = Color(0xFF8ABB6C); // Green accent

  static const Color accentDark = Color(0xFF7AA85C); // Dark green accent

  /// Secondary Colors - Complementary colors for green theme
  static const Color secondary = Color(0xFFF0F7EC); // Light green background
  static const Color secondaryLight = Color(0xFFF8FBF6); // Very light green
  static const Color tertiary = Color(0xFF4A4A4A); // Primary text color
  static const Color tertiaryLight = Color(0xFF8A8A8A); // Secondary text color
  static const Color tertiaryAccent = Color(0xFFE8F5E8); // Light green border

  /// Surface Colors - Clean backgrounds with green tints
  static const Color surface = Color(0xFFFFFFFF); // Pure White for cards
  static const Color surfaceVariant = Color(
    0xFFF8FBF6,
  ); // Very light green background
  static const Color surfaceContainer = Color(
    0xFFF0F7EC,
  ); // Light green container
  static const Color surfaceContainerHigh = Color(
    0xFFF8FBF6,
  ); // High elevation light green
  static const Color surfaceContainerHighest = Color(
    0xFFFCFDFB,
  ); // Highest elevation
  static const Color surfaceElevated = Color(0xFFFAFCF8); // Elevated surface
  static const Color surfaceDim = Color(0xFFEDF4E8); // Dimmed green surface
  static const Color surfaceBright = Color(0xFFFFFFFF); // Bright surface
  static const Color background = Color(
    0xFFF8FBF6,
  ); // Main light green background
  static const Color backgroundSecondary = Color(
    0xFFF0F7EC,
  ); // Secondary green background

  /// Border and Outline Colors - Green theme
  static const Color border = Color(0xFFE8F5E8); // Light green border
  static const Color borderLight = Color(0xFFF0F7EC); // Very light green border
  static const Color outline = Color(0xFFE8F5E8); // Green outline
  static const Color outlineVariant = Color(
    0xFFF0F7EC,
  ); // Lighter green outline

  /// Text Colors - Matching discover screen exactly
  static const Color textPrimary = Color(
    0xFF4A4A4A,
  ); // Primary text from discover
  static const Color textSecondary = Color(
    0xFF8A8A8A,
  ); // Secondary text from discover
  static const Color textTertiary = Color(
    0xFF8A8A8A,
  ); // Tertiary text same as secondary
  static const Color textOnPrimary = Color(0xFFFFFFFF); // White text on beige
  static const Color textHint = Color(
    0xFF8A8A8A,
  ); // Hint text same as secondary

  /// Status Colors
  static const Color success = Color(0xFF4CAF50); // Success green
  static const Color warning = Color(0xFFFF9800); // Warning orange
  static const Color error = Color(0xFFF44336); // Error red
  static const Color info = Color(0xFF2196F3); // Info blue

  /// Shadow Colors - iOS-style soft shadows
  static const Color shadow = Color(0x08000000); // Ultra subtle shadow
  static const Color shadowLight = Color(0x04000000); // Very light iOS shadow
  static const Color shadowMedium = Color(0x0A000000); // Gentle iOS shadow
  static const Color shadowStrong = Color(0x15000000); // Defined iOS shadow
  static const Color shadowWarm = Color(0x08A8D4A8); // Green tinted shadow

  // ==================== GRADIENTS ====================
  // iOS-style subtle gradients

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [surface, surfaceVariant],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  /// iOS-style warm card gradient
  static const LinearGradient cardGradient = LinearGradient(
    colors: [surface, surfaceVariant],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Subtle honey accent gradient
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ==================== SPACING ====================

  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  // ==================== BORDER RADIUS ====================

  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 20.0;
  static const double radiusXxl = 24.0;
  static const double radiusRound = 50.0;

  // ==================== ELEVATION ====================

  static const double elevationNone = 0.0;
  static const double elevationSm = 2.0;
  static const double elevationMd = 4.0;
  static const double elevationLg = 8.0;
  static const double elevationXl = 12.0;
  static const double elevationXxl = 16.0;

  // ==================== TYPOGRAPHY ====================

  /// Typography Hierarchy:
  /// - Concert One: Used for titles, headings, app name, and section headers
  ///   (display*, headline*, title* styles) - Creative and eye-catching with natural weight
  /// - Quicksand: Used for body text, descriptions, labels, and UI elements
  ///   (body*, label* styles) - Softer and balanced for excellent readability
  ///
  /// This creates a creative, modern, and friendly visual hierarchy with Concert One
  /// providing personality for important elements while Quicksand ensures
  /// excellent readability for content with a playful yet professional feel.

  static TextTheme get textTheme => GoogleFonts.quicksandTextTheme().copyWith(
    // Display styles - Concert One for large titles and app name
    displayLarge: GoogleFonts.concertOne(
      fontSize: 100,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      letterSpacing: -0.25,
      color: textPrimary,
    ),
    displayMedium: GoogleFonts.concertOne(
      fontSize: 45,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      color: textPrimary,
    ),
    displaySmall: GoogleFonts.concertOne(
      fontSize: 36,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      color: textPrimary,
    ),

    // Headline styles - Concert One for section headers and important headings
    headlineLarge: GoogleFonts.concertOne(
      fontSize: 32,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      letterSpacing: -0.5,
      color: textPrimary,
    ),
    headlineMedium: GoogleFonts.concertOne(
      fontSize: 28,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      letterSpacing: -0.25,
      color: textPrimary,
    ),
    headlineSmall: GoogleFonts.concertOne(
      fontSize: 24,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      color: textPrimary,
    ),

    // Title styles - Concert One for titles and onboarding titles
    titleLarge: GoogleFonts.concertOne(
      fontSize: 22,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      color: textPrimary,
    ),
    titleMedium: GoogleFonts.concertOne(
      fontSize: 18,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      letterSpacing: 0.15,
      color: textPrimary,
    ),
    titleSmall: GoogleFonts.concertOne(
      fontSize: 16,
      fontWeight: FontWeight.w400, // Concert One's natural weight
      letterSpacing: 0.1,
      color: textPrimary,
    ),

    // Body styles - Quicksand for readable body text and descriptions
    bodyLarge: GoogleFonts.quicksand(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.3,
      color: textPrimary,
      height: 1.5, // Better line height for readability
    ),
    bodyMedium: GoogleFonts.quicksand(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.2,
      color: textPrimary,
      height: 1.4,
    ),
    bodySmall: GoogleFonts.quicksand(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.3,
      color: textSecondary,
      height: 1.3,
    ),

    // Label styles - Quicksand for UI labels and buttons
    labelLarge: GoogleFonts.quicksand(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      color: textPrimary,
    ),
    labelMedium: GoogleFonts.quicksand(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.4,
      color: textPrimary,
    ),
    labelSmall: GoogleFonts.quicksand(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.4,
      color: textSecondary,
    ),
  );

  // ==================== COMPONENT STYLES ====================

  /// Card decoration with consistent styling
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(radiusLg),
    border: Border.all(color: border, width: 1),
    boxShadow: [
      BoxShadow(
        color: shadowMedium,
        blurRadius: elevationMd,
        offset: const Offset(0, 2),
      ),
    ],
  );

  /// Elevated card decoration
  static BoxDecoration get elevatedCardDecoration => BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(radiusLg),
    boxShadow: [
      BoxShadow(
        color: primary.withValues(alpha: 0.1),
        blurRadius: elevationLg,
        offset: const Offset(0, 4),
        spreadRadius: -2,
      ),
      BoxShadow(
        color: shadowMedium,
        blurRadius: elevationMd,
        offset: const Offset(0, 2),
      ),
    ],
  );

  /// Button decoration
  static BoxDecoration get primaryButtonDecoration => BoxDecoration(
    gradient: primaryGradient,
    borderRadius: BorderRadius.circular(radiusRound),
    boxShadow: [
      BoxShadow(
        color: primary.withValues(alpha: 0.3),
        blurRadius: elevationLg,
        offset: const Offset(0, 4),
        spreadRadius: -2,
      ),
    ],
  );

  /// Input field decoration
  static InputDecoration inputDecoration({
    String? hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) => InputDecoration(
    hintText: hintText,
    hintStyle: textTheme.bodyMedium?.copyWith(color: textHint),
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: surfaceContainer,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusLg),
      borderSide: BorderSide(color: border, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusLg),
      borderSide: BorderSide(color: border, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusLg),
      borderSide: BorderSide(color: primary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusLg),
      borderSide: BorderSide(color: error, width: 1),
    ),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: spacingMd,
      vertical: spacingMd,
    ),
  );

  // ==================== MATERIAL 3 THEME ====================

  /// Light theme configuration
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
      primary: primary,
      onPrimary: textOnPrimary,
      secondary: secondary,
      tertiary: tertiary,
      surface: surface,
      onSurface: textPrimary,
      error: error,
      outline: outline,
      outlineVariant: outlineVariant,
    ),
    textTheme: textTheme,

    // AppBar theme - Beige background with dark text
    appBarTheme: AppBarTheme(
      backgroundColor: surfaceContainer, // Beige background
      foregroundColor: textPrimary, // Dark text
      elevation: elevationNone,
      centerTitle: true,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        color: textPrimary, // Dark text on beige
        fontWeight: FontWeight.w400, // Concert One's natural weight
      ),
      iconTheme: const IconThemeData(color: textPrimary), // Dark icons
    ),

    // Card theme
    cardTheme: CardThemeData(
      color: surface,
      elevation: elevationSm,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusLg),
      ),
      margin: const EdgeInsets.all(spacingSm),
    ),

    // Elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: textOnPrimary,
        elevation: elevationMd,
        padding: const EdgeInsets.symmetric(
          horizontal: spacingLg,
          vertical: spacingMd,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusRound),
        ),
        textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),

    // Text button theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primary,
        padding: const EdgeInsets.symmetric(
          horizontal: spacingMd,
          vertical: spacingSm,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
        textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),

    // Outlined button theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary,
        side: BorderSide(color: primary, width: 1.5),
        padding: const EdgeInsets.symmetric(
          horizontal: spacingLg,
          vertical: spacingMd,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusRound),
        ),
        textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),

    // Input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceContainer,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusLg),
        borderSide: BorderSide(color: border, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusLg),
        borderSide: BorderSide(color: border, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusLg),
        borderSide: BorderSide(color: primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusLg),
        borderSide: BorderSide(color: error, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: spacingMd,
        vertical: spacingMd,
      ),
      hintStyle: textTheme.bodyMedium?.copyWith(color: textHint),
    ),

    // Bottom navigation bar theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primary,
      unselectedItemColor: textTertiary,
      type: BottomNavigationBarType.fixed,
      elevation: elevationMd,
      selectedLabelStyle: textTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: textTheme.labelSmall,
    ),

    // Progress indicator theme
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primary,
      linearTrackColor: surfaceContainer,
      circularTrackColor: surfaceContainer,
    ),

    // Switch theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary;
        }
        return textTertiary;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryLight.withValues(alpha: 0.5);
        }
        return surfaceContainer;
      }),
    ),

    // Chip theme
    chipTheme: ChipThemeData(
      backgroundColor: surfaceContainer,
      selectedColor: primaryLight.withValues(alpha: 0.2),
      labelStyle: textTheme.labelMedium,
      padding: const EdgeInsets.symmetric(
        horizontal: spacingMd,
        vertical: spacingSm,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusXl),
      ),
    ),

    // Divider theme
    dividerTheme: const DividerThemeData(color: border, thickness: 1, space: 1),
  );

  /// Dark theme configuration (for future implementation)
  static ThemeData get darkTheme => lightTheme.copyWith(
    brightness: Brightness.dark,
    // Dark theme customizations can be added here
  );

  // ==================== MODERN COMPONENT STYLES ====================

  /// iOS-style card decoration with soft shadows and rounded corners
  static BoxDecoration get modernCardDecoration => BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(radiusXl), // More rounded for iOS feel
    boxShadow: [
      BoxShadow(
        color: shadowLight,
        blurRadius: 8,
        offset: const Offset(0, 2),
        spreadRadius: 0,
      ),
      BoxShadow(
        color: shadowWarm.withValues(alpha: 0.3),
        blurRadius: 4,
        offset: const Offset(0, 1),
      ),
    ],
  );

  /// iOS-style elevated card decoration
  static BoxDecoration get iosCardDecoration => BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(radiusXl),
    boxShadow: [
      BoxShadow(
        color: shadowMedium,
        blurRadius: 12,
        offset: const Offset(0, 4),
        spreadRadius: -2,
      ),
      BoxShadow(
        color: shadowLight,
        blurRadius: 6,
        offset: const Offset(0, 2),
        spreadRadius: 0,
      ),
    ],
  );

  /// Premium card decoration for important content
  static BoxDecoration get premiumCardDecoration => BoxDecoration(
    color: surface,
    borderRadius: BorderRadius.circular(radiusXl),
    boxShadow: [
      BoxShadow(
        color: primary.withValues(alpha: 0.1),
        blurRadius: elevationLg,
        offset: const Offset(0, 4),
        spreadRadius: -2,
      ),
      BoxShadow(
        color: shadowMedium,
        blurRadius: elevationMd,
        offset: const Offset(0, 2),
      ),
    ],
  );

  /// Modern button style for primary actions
  static ButtonStyle get primaryButtonStyle => ElevatedButton.styleFrom(
    backgroundColor: primary,
    foregroundColor: textOnPrimary,
    elevation: elevationSm,
    shadowColor: primary.withValues(alpha: 0.3),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusLg),
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: spacingLg,
      vertical: spacingMd,
    ),
    minimumSize: const Size(120, 48),
  );

  /// Modern button style for secondary actions
  static ButtonStyle get secondaryButtonStyle => OutlinedButton.styleFrom(
    foregroundColor: primary,
    side: BorderSide(color: primary, width: 1.5),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusLg),
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: spacingLg,
      vertical: spacingMd,
    ),
    minimumSize: const Size(120, 48),
  );

  /// Modern input decoration for text fields
  static InputDecoration modernInputDecoration({
    required String labelText,
    String? hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) => InputDecoration(
    labelText: labelText,
    hintText: hintText,
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: surfaceContainer,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusMd),
      borderSide: BorderSide(color: border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusMd),
      borderSide: BorderSide(color: border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusMd),
      borderSide: BorderSide(color: primary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(radiusMd),
      borderSide: BorderSide(color: error, width: 1.5),
    ),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: spacingMd,
      vertical: spacingMd,
    ),
  );

  // ==================== STANDARD APPBAR ====================

  /// Standard AppBar for all screens matching the beige design
  static AppBar buildAppBar({
    required String title,
    List<Widget>? actions,
    Widget? leading,
    bool automaticallyImplyLeading = false,
    PreferredSizeWidget? bottom,
  }) {
    return AppBar(
      elevation: 0,
      centerTitle: true, // Center title like in the design
      automaticallyImplyLeading: automaticallyImplyLeading,
      titleSpacing: spacingLg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(radiusXl)),
      ),
      toolbarHeight: 64,
      title: Text(
        title,
        style: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w400,
          color: textPrimary, // Dark text on beige
        ),
      ),
      foregroundColor: textPrimary,
      backgroundColor: surfaceContainer, // Beige background
      leading: leading,
      actions: actions != null
          ? [...actions, SizedBox(width: spacingSm)]
          : null,
      bottom: bottom,
    );
  }
}
