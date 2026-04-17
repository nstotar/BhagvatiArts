import 'package:flutter/material.dart';
import 'package:bhagvati_arts/features/auth/login_screen.dart';
import 'package:bhagvati_arts/features/auth/user_creation_screen.dart';
import 'package:bhagvati_arts/features/products/home_screen.dart';
import 'package:bhagvati_arts/features/onboarding/splash_screen.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String login = '/';
  static const String register = '/register';
  static const String home = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const UserCreationScreen());
      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());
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
}
