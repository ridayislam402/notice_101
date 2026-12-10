import 'package:material_ui/material_ui.dart';

/// Semantic color tokens for Notice 101, exposed via [ThemeExtension].
@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.primaryAccent,
    required this.softTint,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkMuted,
    required this.errorAccent,
    required this.errorTint,
    required this.unreadSurface,
    required this.unreadBorder,
    required this.readSurface,
    required this.readBorder,
    required this.chipUnselectedBg,
    required this.chipUnselectedBorder,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarBg,
    required this.snackbarAction,
  });

  final Color primaryAccent;
  final Color softTint;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color errorAccent;
  final Color errorTint;
  final Color unreadSurface;
  final Color unreadBorder;
  final Color readSurface;
  final Color readBorder;
  final Color chipUnselectedBg;
  final Color chipUnselectedBorder;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarBg;
  final Color snackbarAction;

  static const light = NoticeColors(
    primaryAccent: Color(0xFF0891B2),
    softTint: Color(0xFFE6F6FA),
    inkPrimary: Color(0xFF0F2530),
    inkSecondary: Color(0xFF526671),
    inkMuted: Color(0xFF8A9CA6),
    errorAccent: Color(0xFFE5484D),
    errorTint: Color(0xFFFDECEC),
    unreadSurface: Color(0xFFFFFFFF),
    unreadBorder: Color(0xFFBBE6F0),
    readSurface: Color(0xFFF7FAFB),
    readBorder: Color(0xFFE4ECEF),
    chipUnselectedBg: Color(0xFFFFFFFF),
    chipUnselectedBorder: Color(0xFFD5E1E6),
    skeletonBase: Color(0xFFE2E8EC),
    skeletonHighlight: Color(0xFFF1F5F7),
    snackbarBg: Color(0xFF0F2530),
    snackbarAction: Color(0xFF38BDF8),
  );

  static const dark = NoticeColors(
    primaryAccent: Color(0xFF22B8CF),
    softTint: Color(0xFF103340),
    inkPrimary: Color(0xFFEAF3F6),
    inkSecondary: Color(0xFFA6BCC6),
    inkMuted: Color(0xFF6B818C),
    errorAccent: Color(0xFFF87171),
    errorTint: Color(0xFF3A1D21),
    unreadSurface: Color(0xFF13252E),
    unreadBorder: Color(0xFF1B4B5A),
    readSurface: Color(0xFF0E1B22),
    readBorder: Color(0xFF1A2C35),
    chipUnselectedBg: Color(0xFF13252E),
    chipUnselectedBorder: Color(0xFF243B46),
    skeletonBase: Color(0xFF1D313B),
    skeletonHighlight: Color(0xFF27404D),
    snackbarBg: Color(0xFF1A323E),
    snackbarAction: Color(0xFF38BDF8),
  );

  @override
  NoticeColors copyWith({
    Color? primaryAccent,
    Color? softTint,
    Color? inkPrimary,
    Color? inkSecondary,
    Color? inkMuted,
    Color? errorAccent,
    Color? errorTint,
    Color? unreadSurface,
    Color? unreadBorder,
    Color? readSurface,
    Color? readBorder,
    Color? chipUnselectedBg,
    Color? chipUnselectedBorder,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarBg,
    Color? snackbarAction,
  }) {
    return NoticeColors(
      primaryAccent: primaryAccent ?? this.primaryAccent,
      softTint: softTint ?? this.softTint,
      inkPrimary: inkPrimary ?? this.inkPrimary,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      inkMuted: inkMuted ?? this.inkMuted,
      errorAccent: errorAccent ?? this.errorAccent,
      errorTint: errorTint ?? this.errorTint,
      unreadSurface: unreadSurface ?? this.unreadSurface,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      readSurface: readSurface ?? this.readSurface,
      readBorder: readBorder ?? this.readBorder,
      chipUnselectedBg: chipUnselectedBg ?? this.chipUnselectedBg,
      chipUnselectedBorder: chipUnselectedBorder ?? this.chipUnselectedBorder,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  NoticeColors lerp(ThemeExtension<NoticeColors>? other, double t) {
    if (other is! NoticeColors) return this;
    return NoticeColors(
      primaryAccent: Color.lerp(primaryAccent, other.primaryAccent, t)!,
      softTint: Color.lerp(softTint, other.softTint, t)!,
      inkPrimary: Color.lerp(inkPrimary, other.inkPrimary, t)!,
      inkSecondary: Color.lerp(inkSecondary, other.inkSecondary, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      errorAccent: Color.lerp(errorAccent, other.errorAccent, t)!,
      errorTint: Color.lerp(errorTint, other.errorTint, t)!,
      unreadSurface: Color.lerp(unreadSurface, other.unreadSurface, t)!,
      unreadBorder: Color.lerp(unreadBorder, other.unreadBorder, t)!,
      readSurface: Color.lerp(readSurface, other.readSurface, t)!,
      readBorder: Color.lerp(readBorder, other.readBorder, t)!,
      chipUnselectedBg: Color.lerp(
        chipUnselectedBg,
        other.chipUnselectedBg,
        t,
      )!,
      chipUnselectedBorder: Color.lerp(
        chipUnselectedBorder,
        other.chipUnselectedBorder,
        t,
      )!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
    );
  }
}

/// Consistent spacing and radius tokens exposed via [ThemeExtension].
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 16,
    this.xl = 24,
    this.cardRadius = 16,
    this.chipRadius = 20,
    this.iconBoxRadius = 12,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double cardRadius;
  final double chipRadius;
  final double iconBoxRadius;

  static const standard = AppSpacing();

  @override
  AppSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? cardRadius,
    double? chipRadius,
    double? iconBoxRadius,
  }) {
    return AppSpacing(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      cardRadius: cardRadius ?? this.cardRadius,
      chipRadius: chipRadius ?? this.chipRadius,
      iconBoxRadius: iconBoxRadius ?? this.iconBoxRadius,
    );
  }

  @override
  AppSpacing lerp(ThemeExtension<AppSpacing>? other, double t) {
    if (other is! AppSpacing) return this;
    return this;
  }
}

/// Convenience extension to read Notice 101 theme tokens directly from [BuildContext].
extension NoticeThemeContext on BuildContext {
  NoticeColors get noticeColors =>
      Theme.of(this).extension<NoticeColors>() ?? NoticeColors.light;

  AppSpacing get appSpacing =>
      Theme.of(this).extension<AppSpacing>() ?? AppSpacing.standard;
}

/// App-wide light and dark Material 3 themes.
class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    const colors = NoticeColors.light;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.primaryAccent,
      brightness: Brightness.light,
      primary: colors.primaryAccent,
      onPrimary: Colors.white,
      primaryContainer: colors.softTint,
      onPrimaryContainer: colors.inkPrimary,
      error: colors.errorAccent,
      surface: const Color(0xFFF4F8FA),
      onSurface: colors.inkPrimary,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      noticeColors: colors,
      scaffoldBg: const Color(0xFFF4F8FA),
    );
  }

  static ThemeData dark() {
    const colors = NoticeColors.dark;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.primaryAccent,
      brightness: Brightness.dark,
      primary: colors.primaryAccent,
      onPrimary: const Color(0xFF071318),
      primaryContainer: colors.softTint,
      onPrimaryContainer: colors.inkPrimary,
      error: colors.errorAccent,
      surface: const Color(0xFF0A141A),
      onSurface: colors.inkPrimary,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      noticeColors: colors,
      scaffoldBg: const Color(0xFF0A141A),
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required NoticeColors noticeColors,
    required Color scaffoldBg,
  }) {
    const spacing = AppSpacing.standard;
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      extensions: [noticeColors, spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: noticeColors.inkPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: noticeColors.inkPrimary,
          letterSpacing: -0.3,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: noticeColors.snackbarBg,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: noticeColors.snackbarAction,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.md),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: noticeColors.primaryAccent,
          foregroundColor: colorScheme.onPrimary,
          padding: EdgeInsets.symmetric(
            horizontal: spacing.xl,
            vertical: spacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.md),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: noticeColors.inkPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: noticeColors.inkPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 1.45,
          color: noticeColors.inkSecondary,
        ),
        labelMedium: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: noticeColors.inkSecondary,
        ),
      ),
    );
  }
}
