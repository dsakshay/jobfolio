/// App-wide constants — spacing, sizing, animation durations, etc.
///
/// Centralizing these values ensures consistency across the UI and makes
/// it easy to tweak the app's look and feel in one place.
class AppConstants {
  const AppConstants._();

  // -- Spacing --
  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacingMd = 16;
  static const double spacingLg = 24;
  static const double spacingXl = 32;

  // -- Border radius --
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;

  // -- Animation durations (milliseconds) --
  static const int animFast = 200;
  static const int animNormal = 300;
  static const int animSlow = 500;
}
