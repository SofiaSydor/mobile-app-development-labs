import 'package:material_ui/material_ui.dart';

/// Standard paddings and gaps, used by every screen.
abstract final class AppSpacing {
  /// Small gap.
  static const double small = 8;

  /// Medium gap.
  static const double medium = 16;

  /// Large gap.
  static const double large = 24;
}

/// One color palette for the whole application.
abstract final class AppTheme {
  /// Main color, the whole palette is generated from it.
  static const Color seed = Color(0xFF00796B);

  /// Light theme of the application.
  static ThemeData light() => ThemeData(colorSchemeSeed: seed);
}
