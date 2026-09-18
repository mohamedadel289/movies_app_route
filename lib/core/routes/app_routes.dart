import 'package:flutter/material.dart';
import 'package:movies_app/core/models/movie.dart';
import 'package:movies_app/features/auth/forget_password.dart';
import 'package:movies_app/features/auth/login_screen.dart';
import 'package:movies_app/features/auth/register_screen.dart';
import 'package:movies_app/features/home/main_layout.dart';
import 'package:movies_app/features/movie_details/movie_details_screen.dart';
import 'package:movies_app/features/onboarding/onboarding_view.dart';
import 'package:movies_app/features/profile/profile_screen.dart';
import 'package:movies_app/features/profile/update_profile_screen.dart';
import 'package:movies_app/features/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String updateProfile = '/update_profile';
  static const String movieDetails = '/movie_details';
  static const String forgetPassword = '/forget_password';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingView());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case forgetPassword:
        return MaterialPageRoute(builder: (_) => const ForgetPassword());
      case home:
        return MaterialPageRoute(builder: (_) => const MainLayout());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case updateProfile:
        return MaterialPageRoute(builder: (_) => const UpdateProfileScreen());
      case movieDetails:
        final movie = settings.arguments as Movie?;
        if (movie == null) {
          return _errorRoute('Movie details require a Movie object');
        }
        return MaterialPageRoute(
          builder: (_) => MovieDetailsScreen(movie: movie),
        );
      default:
        return _errorRoute('Page not found');
    }
  }

  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Text(
            message,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}