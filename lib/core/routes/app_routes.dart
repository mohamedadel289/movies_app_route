import 'package:flutter/material.dart';
import 'package:movies_app/features/auth/login_screen.dart';
<<<<<<< HEAD
import 'package:movies_app/features/auth/register_screen.dart';
=======
import 'package:movies_app/features/movie_details/movie_details_screen.dart';
import 'package:movies_app/features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_view.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/home/main_layout.dart';
>>>>>>> 43cd407f5aaa766858796093d3dd100c18ffdc5d

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String movieDetails = '/movie_details';
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
     // case splash:
       // return MaterialPageRoute(builder: (_) => const SplashScreen());
      //case onboarding:
       // return MaterialPageRoute(builder: (_) => const OnboardingView());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
<<<<<<< HEAD
        case register:
        return MaterialPageRoute(builder: (_) =>  RegisterScreen());
=======
      case home:
        return MaterialPageRoute(builder: (_) => const MainLayout());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case movieDetails:
        return MaterialPageRoute(builder: (_) => const MovieDetailsScreen());
>>>>>>> 43cd407f5aaa766858796093d3dd100c18ffdc5d
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
        );
    }
  }
}
