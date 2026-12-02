import 'package:flutter/material.dart';

/// Corner radius tokens for Tonalis components.
abstract final class AppRadius {
  static const double xs = 6.0;
  static const double sm = 10.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double pill = 9999.0;

  static const BorderRadius card = BorderRadius.all(Radius.circular(md));
  static const BorderRadius sheet = BorderRadius.vertical(
    top: Radius.circular(lg),
  );
  static const BorderRadius button = BorderRadius.all(Radius.circular(pill));
}
