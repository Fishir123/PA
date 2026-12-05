import 'package:flutter/material.dart';

/// Token tipografi SARONG ANKER dari Stitch Design System:
/// - Display & Headline: Wix Madefor Display
/// - Title, Body, Label: Instrument Sans
/// - Mono: Source Code Pro
class AppTypography {
  AppTypography._();

  static const String displayFamily = 'WixMadeforDisplay';
  static const String bodyFamily = 'InstrumentSans';
  static const String monoFamily = 'SourceCodePro';

  static const List<FontFeature> tabularNums = [FontFeature.tabularFigures()];

  static TextStyle _style({
    required String family,
    required double size,
    required double lineHeightPx,
    required double weight,
    double letterSpacing = 0.0,
    Color? color,
    bool tabular = false,
  }) {
    final fw = weight >= 700
        ? FontWeight.w700
        : weight >= 600
            ? FontWeight.w600
            : weight >= 500
                ? FontWeight.w500
                : FontWeight.w400;
    return TextStyle(
      fontFamily: family,
      fontSize: size,
      height: lineHeightPx / size,
      fontWeight: fw,
      fontVariations: [FontVariation('wght', weight)],
      letterSpacing: letterSpacing,
      color: color,
      fontFeatures: tabular ? tabularNums : null,
    );
  }

  static TextStyle displayLg({Color? color}) => _style(
        family: displayFamily,
        size: 36,
        lineHeightPx: 44,
        weight: 700,
        letterSpacing: -0.5,
        color: color,
      );

  static TextStyle displayLgMobile({Color? color, bool tabular = false}) =>
      _style(
        family: displayFamily,
        size: 28,
        lineHeightPx: 34,
        weight: 700,
        letterSpacing: -0.25,
        color: color,
        tabular: tabular,
      );

  static TextStyle headlineLg({Color? color}) => _style(
        family: displayFamily,
        size: 24,
        lineHeightPx: 30,
        weight: 700,
        letterSpacing: -0.2,
        color: color,
      );

  static TextStyle headlineMd({Color? color, bool tabular = false}) => _style(
        family: displayFamily,
        size: 20,
        lineHeightPx: 26,
        weight: 600,
        letterSpacing: -0.1,
        color: color,
        tabular: tabular,
      );

  static TextStyle titleLg({Color? color}) => _style(
        family: displayFamily,
        size: 18,
        lineHeightPx: 24,
        weight: 600,
        color: color,
      );

  static TextStyle titleMd({Color? color}) => _style(
        family: bodyFamily,
        size: 16,
        lineHeightPx: 22,
        weight: 600,
        color: color,
      );

  static TextStyle bodyLg({Color? color}) => _style(
        family: bodyFamily,
        size: 15,
        lineHeightPx: 22,
        weight: 400,
        color: color,
      );

  static TextStyle bodyMd({
    Color? color,
    double weight = 400,
    bool tabular = false,
  }) =>
      _style(
        family: bodyFamily,
        size: 14,
        lineHeightPx: 20,
        weight: weight,
        color: color,
        tabular: tabular,
      );

  static TextStyle bodySm({
    Color? color,
    double weight = 400,
    bool tabular = false,
  }) =>
      _style(
        family: bodyFamily,
        size: 12,
        lineHeightPx: 16,
        weight: weight,
        letterSpacing: 0.1,
        color: color,
        tabular: tabular,
      );

  static TextStyle labelLg({Color? color}) => _style(
        family: bodyFamily,
        size: 14,
        lineHeightPx: 18,
        weight: 600,
        letterSpacing: 0.1,
        color: color,
      );

  static TextStyle labelMd({Color? color}) => _style(
        family: bodyFamily,
        size: 12,
        lineHeightPx: 16,
        weight: 600,
        letterSpacing: 0.2,
        color: color,
      );

  static TextStyle labelSm({Color? color}) => _style(
        family: bodyFamily,
        size: 11,
        lineHeightPx: 14,
        weight: 600,
        letterSpacing: 0.2,
        color: color,
      );

  static TextStyle monoMd({Color? color, bool tabular = true}) => _style(
        family: monoFamily,
        size: 13,
        lineHeightPx: 18,
        weight: 600,
        color: color,
        tabular: tabular,
      );

  static TextStyle monoSm({Color? color, bool tabular = true}) => _style(
        family: monoFamily,
        size: 12,
        lineHeightPx: 16,
        weight: 500,
        color: color,
        tabular: tabular,
      );

  static TextStyle monoHeadline({Color? color}) => _style(
        family: monoFamily,
        size: 20,
        lineHeightPx: 26,
        weight: 600,
        color: color,
        tabular: true,
      );

  static TextStyle monoTitle({Color? color}) => _style(
        family: monoFamily,
        size: 16,
        lineHeightPx: 22,
        weight: 600,
        color: color,
        tabular: true,
      );
}
