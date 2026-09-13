import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 666), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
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
              width: 120.w,
              height: 120.h,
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
