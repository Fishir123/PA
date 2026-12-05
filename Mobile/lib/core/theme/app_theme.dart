import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(Brightness.light, SarongPalette.light);
  static ThemeData get dark => _build(Brightness.dark, SarongPalette.dark);

  static ThemeData _build(Brightness brightness, SarongPalette p) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      primaryContainer: p.primaryContainer,
      onPrimaryContainer: p.onPrimaryContainer,
      secondary: p.secondary,
      onSecondary: p.onSecondary,
      secondaryContainer: p.secondaryContainer,
      onSecondaryContainer: p.onSecondaryContainer,
      error: p.error,
      onError: p.onError,
      errorContainer: p.errorContainer,
      onErrorContainer: p.onErrorContainer,
      surface: p.surface,
      onSurface: p.onSurface,
      onSurfaceVariant: p.onSurfaceVariant,
      outline: p.outline,
      outlineVariant: p.outlineVariant,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.surface,
      fontFamily: AppTypography.bodyFamily,
      extensions: [p],
      dividerTheme: DividerThemeData(
        color: p.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surfaceContainerLowest,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterMd,
          vertical: AppSpacing.gutterMd,
        ),
        hintStyle: AppTypography.bodyMd(
          color: p.onSurfaceVariant.withValues(alpha: 0.7),
        ),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.brDefault,
          borderSide: BorderSide(color: p.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.brDefault,
          borderSide: BorderSide(color: p.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppSpacing.brDefault,
          borderSide: BorderSide(color: p.primary, width: 1.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppSpacing.brDefault),
      ),
    );
  }
}

/// Pembungkus responsif agar pada layar lebar (Web / Desktop) tetap tampil
/// proporsional seperti frame mobile Stitch (390px-430px), sementara di HP asli
/// menggunakan lebar penuh layar secara native.
class MobileViewportFrame extends StatelessWidget {
  final Widget child;
  final Color? backdropColor;

  const MobileViewportFrame({
    super.key,
    required this.child,
    this.backdropColor,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= 480) {
          return child;
        }
        final p = SarongPalette.of(context);
        return ColoredBox(
          color: backdropColor ?? p.surfaceContainerHigh,
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 412),
              decoration: BoxDecoration(
                color: p.surface,
                border: Border.symmetric(
                  vertical: BorderSide(color: p.outlineVariant),
                ),
              ),
              clipBehavior: Clip.hardEdge,
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  size: Size(412, constraints.maxHeight),
                ),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
