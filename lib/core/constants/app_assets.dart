/// App-wide asset path constants
/// Define all asset paths used throughout the app here
class AppAssets {
  AppAssets._();

  // Images Base Path
  static const String _imagesPath = 'assets/images';
  static const String _iconsPath = 'assets/icons';
  static const String _animationsPath = 'assets/animations';

  // Images
  static const String logo = '$_imagesPath/logo.png';
  static const String placeholder = '$_imagesPath/placeholder.png';
  static const String emptyState = '$_imagesPath/empty_state.png';
  static const String errorState = '$_imagesPath/error_state.png';

  // Icons
  static const String homeIcon = '$_iconsPath/home.png';
  static const String profileIcon = '$_iconsPath/profile.png';
  static const String settingsIcon = '$_iconsPath/settings.png';

  // Animations (if using Lottie or similar)
  static const String loadingAnimation = '$_animationsPath/loading.json';
  static const String successAnimation = '$_animationsPath/success.json';

  // Note: Remember to add these assets to pubspec.yaml
  // assets:
  //   - assets/images/
  //   - assets/icons/
  //   - assets/animations/
}

