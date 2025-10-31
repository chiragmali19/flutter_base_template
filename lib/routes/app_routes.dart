import 'package:flutter/material.dart';
import '../view/splash/splash_screen.dart';
import '../view/home/home_screen.dart';
import '../view/profile/profile_screen.dart';

/// App routes configuration
/// Centralized route management for navigation
class AppRoutes {
  AppRoutes._();

  // Route names
  static const String splash = '/';
  static const String home = '/home';
  static const String profile = '/profile';

  /// Route generator
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }

  /// Route map (alternative to generateRoute)
  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        home: (context) => const HomeScreen(),
        profile: (context) => const ProfileScreen(),
      };
}

