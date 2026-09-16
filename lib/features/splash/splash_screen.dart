import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
        //   Navigator.pushReplacementNamed(context, AppRoutes.home);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Stack(
        children: [
          Center(
            child: Image.asset(
              'assets/images/splash_logo.png',
              width: 200.w,
              height: 200.h,
              fit: BoxFit.contain,
            ),
          ),

          Positioned(
            bottom: 40.h,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/splash_footer.png',
              width: 100.w,
              height: 100.h,
              fit: BoxFit.contain,
            ),
          ),

          Positioned(
            bottom: 12.h,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Supervised by Mohamed Nabil',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textWhite,
                  fontSize: 14.sp,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }
}
