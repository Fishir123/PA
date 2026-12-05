import 'package:flutter/material.dart';

/// Token jarak (spacing) & sudut (borderRadius) sesuai Stitch Design System.
class AppSpacing {
  AppSpacing._();

  static const double gutterXs = 4.0;
  static const double gutterSm = 8.0;
  static const double gutterMd = 12.0;
  static const double gutterLg = 16.0;
  static const double gutterXl = 24.0;
  static const double section = 24.0;
  static const double pageMargin = 16.0;

  // Border Radius Tokens
  static const double radiusSm = 6.0;
  static const double radiusDefault = 10.0; // rounded
  static const double radiusMd = 12.0; // rounded-md
  static const double radiusLg = 16.0; // rounded-lg
  static const double radiusXl = 20.0; // rounded-xl
  static const double radiusFull = 9999.0;

  static BorderRadius get brSm => BorderRadius.circular(radiusSm);
  static BorderRadius get brDefault => BorderRadius.circular(radiusDefault);
  static BorderRadius get brMd => BorderRadius.circular(radiusMd);
  static BorderRadius get brLg => BorderRadius.circular(radiusLg);
  static BorderRadius get brXl => BorderRadius.circular(radiusXl);
  static BorderRadius get brFull => BorderRadius.circular(radiusFull);
}
