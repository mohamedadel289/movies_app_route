import 'package:flutter/material.dart';
import 'package:movies_app/features/auth/Forget_password.dart';
import 'package:movies_app/features/auth/login_screen.dart';
import 'package:movies_app/features/auth/register_screen.dart';
import 'package:movies_app/features/home/main_layout.dart';
import 'package:movies_app/features/onboarding/onboarding_view.dart';
import 'package:movies_app/features/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String movieDetails = '/movie_details';
  static const String forgetpassword = '/forget_password';
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingView());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
        case register:
        return MaterialPageRoute(builder: (_) =>  RegisterScreen());
        case forgetpassword:
        return MaterialPageRoute(builder: (_) =>  const ForgetPassword());
        case home:
        return MaterialPageRoute(builder: (_) => const MainLayout());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
        );
    }
  }
}
