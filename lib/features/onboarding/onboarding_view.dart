import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String subtitle;

  const OnboardingModel({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<OnboardingModel> _pages = const [
    OnboardingModel(
      image: 'assets/images/onboarding_1.png',
      title: 'Find Your Next\nFavorite Movie Here',
      subtitle:
          'Get access to a huge library of movies\nto suit all tastes. You will surely like it.',
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_2.png',
      title: 'Discover Movies',
      subtitle:
          'Explore a vast collection of movies in all\nqualities and genres. Find your next\nfavorite film with ease.',
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_3.png',
      title: 'Explore All Genres',
      subtitle:
          'Discover movies from every genre, in all\navailable qualities. Find something new\nand exciting to watch every day.',
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_4.png',
      title: 'Create Watchlists',
      subtitle:
          'Save movies to your watchlist to keep\ntrack of what you want to watch next.\nEnjoy films in various qualities and\ngenres.',
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_5.png',
      title: 'Rate, Review, and Learn',
      subtitle:
          'Share your thoughts on the movies\nyou\'ve watched. Dive deep into film\ndetails and help others discover great\nmovies with your reviews.',
    ),
    OnboardingModel(
      image: 'assets/images/onboarding_6.png',
      title: 'Start Watching Now',
      subtitle: '',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isFirst = _currentIndex == 0;
    final bool isLast = _currentIndex == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Stack(
        children: [
          // Background Image Slider
          PageView.builder(
            controller: _pageController,
            physics: const ClampingScrollPhysics(),
            itemCount: _pages.length,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemBuilder: (context, index) {
              return Image.asset(
                _pages[index].image,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(color: AppColors.primaryDark),
              );
            },
          ),

          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
<<<<<<< HEAD
=======

>>>>>>> 43cd407f5aaa766858796093d3dd100c18ffdc5d
                    AppColors.primaryDark.withValues(alpha: 0.2),
                    AppColors.primaryDark.withValues(alpha: 0.85),
                    AppColors.primaryDark,
                  ],
                  stops: const [0.3, 0.55, 0.75, 1.0],
                ),
              ),
            ),
          ),

          // Bottom Sheet Content
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: AppColors.primaryDark,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.r),
                  topRight: Radius.circular(24.r),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _pages[_currentIndex].title,
                      textAlign: TextAlign.center,
                      style: isFirst
                          ? AppStyles.font36WhiteMedium
                          : AppStyles.font24WhiteBold,
                    ),
                    if (_pages[_currentIndex].subtitle.isNotEmpty) ...[
                      SizedBox(height: 14.h),
                      Text(
                        _pages[_currentIndex].subtitle,
                        textAlign: TextAlign.center,
                        style: AppStyles.font20White60Regular.copyWith(
                          fontSize: 16.sp,
                          height: 1.4,
                        ),
                      ),
                    ],
                    SizedBox(height: 24.h),

                    // Primary Button (Explore Now / Next / Finish)
                    SizedBox(
                      width: double.infinity,
                      height: 50.h,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.yellow,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        onPressed: _nextPage,
                        child: Text(
                          isFirst
                              ? 'Explore Now'
                              : isLast
                              ? 'Finish'
                              : 'Next',
                          style: AppStyles.font20BlackSemiBold,
                        ),
                      ),
                    ),

                    // Back Button (Visible on screens 2 through 6)
                    if (!isFirst) ...[
                      SizedBox(height: 12.h),
                      SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: AppColors.yellow,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                          ),
                          onPressed: _previousPage,
                          child: Text(
                            'Back',
                            style: AppStyles.font20WhiteSemiBold.copyWith(
                              color: AppColors.yellow,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
