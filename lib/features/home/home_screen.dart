import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies_app/core/api/api_service.dart';
import 'package:movies_app/core/routes/app_routes.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/features/home/home_cubit.dart';
import 'package:movies_app/features/home/home_states.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(ApiService())..fetchHomeData(),
      child: const _HomeScreenBody(),
    );
  }
}

class _HomeScreenBody extends StatefulWidget {
  const _HomeScreenBody();

  @override
  State<_HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<_HomeScreenBody> {
  int _activePage = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: _activePage,
      viewportFraction: 0.58,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.yellow),
            );
          } else if (state is HomeErrorState) {
            return Center(
              child: Text(
                'Failed to load movies: ${state.message}',
                style: const TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
            );
          } else if (state is HomeSuccessState) {
            final featured = state.featuredMovies;
            final actionMovies = state.actionMovies;

            if (featured.isEmpty) {
              return const Center(
                child: Text('No movies available', style: TextStyle(color: Colors.white)),
              );
            }

            final currentFeatured = featured[_activePage.clamp(0, featured.length - 1)];

            return SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 110.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Featured Carousel Section ---
                  SizedBox(
                    height: 560.h,
                    width: double.infinity,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned.fill(
                          child: CachedNetworkImage(
                            imageUrl: currentFeatured.largeCoverImage.isNotEmpty
                                ? currentFeatured.largeCoverImage
                                : currentFeatured.posterUrl,
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                            placeholder: (_, _) => const ColoredBox(color: AppColors.cardDark),
                            errorWidget: (_, _, _) => const ColoredBox(color: AppColors.cardDark),
                          ),
                        ),

                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withValues(alpha: 0.35),
                                  Colors.transparent,
                                  Colors.transparent,
                                  AppColors.primaryDark.withValues(alpha: 0.85),
                                  AppColors.primaryDark,
                                ],
                                stops: const [0.0, 0.2, 0.45, 0.75, 1.0],
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          top: 40.h,
                          child: Text(
                            'Available Now',
                            style: GoogleFonts.satisfy(
                              color: AppColors.textWhite,
                              fontSize: 32.sp,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),

                        Positioned(
                          top: 90.h,
                          bottom: 95.h,
                          left: 0,
                          right: 0,
                          child: PageView.builder(
                            controller: _pageController,
                            physics: const BouncingScrollPhysics(),
                            itemCount: featured.length,
                            onPageChanged: (index) {
                              setState(() => _activePage = index);
                            },
                            itemBuilder: (context, index) {
                              final movie = featured[index];
                              final bool isSelected = index == _activePage;

                              return GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.movieDetails,
                                    arguments: movie,
                                  );
                                },
                                child: AnimatedScale(
                                  scale: isSelected ? 1.0 : 0.85,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOutCubic,
                                  child: AnimatedOpacity(
                                    duration: const Duration(milliseconds: 300),
                                    opacity: isSelected ? 1.0 : 0.6,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20.r),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(alpha: 0.4),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(20.r),
                                        child: Stack(
                                          children: [
                                            Positioned.fill(
                                              child: CachedNetworkImage(
                                                imageUrl: movie.posterUrl,
                                                fit: BoxFit.cover,
                                                placeholder: (_, _) =>
                                                    const ColoredBox(color: AppColors.cardDark),
                                                errorWidget: (_, _, _) =>
                                                    const ColoredBox(color: AppColors.cardDark),
                                              ),
                                            ),
                                            Positioned(
                                              top: 8.h,
                                              left: 8.w,
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 6.w,
                                                  vertical: 2.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: AppColors.primaryDark
                                                      .withValues(alpha: 0.72),
                                                  borderRadius: BorderRadius.circular(8.r),
                                                ),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Text(
                                                      movie.rating,
                                                      style: TextStyle(
                                                        color: AppColors.textWhite,
                                                        fontSize: 11.sp,
                                                        fontWeight: FontWeight.bold,
                                                      ),
                                                    ),
                                                    SizedBox(width: 3.w),
                                                    Icon(
                                                      Icons.star,
                                                      color: AppColors.yellow,
                                                      size: 12.sp,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        Positioned(
                          bottom: 25.h,
                          child: Text(
                            'Watch Now',
                            style: GoogleFonts.satisfy(
                              color: AppColors.textWhite,
                              fontSize: 40.sp,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10.h),

                  // --- Action Movies Section ---
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Action', style: AppStyles.font24WhiteBold),
                        Row(
                          children: [
                            Text('See More', style: AppStyles.font14YellowMedium),
                            SizedBox(width: 4.w),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: AppColors.yellow,
                              size: 11.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 12.h),

                  SizedBox(
                    height: 175.h,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: actionMovies.length,
                      separatorBuilder: (_, _) => SizedBox(width: 12.w),
                      itemBuilder: (context, index) {
                        final movie = actionMovies[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.movieDetails,
                              arguments: movie,
                            );
                          },
                          child: SizedBox(
                            width: 120.w,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.4),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14.r),
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: CachedNetworkImage(
                                        imageUrl: movie.posterUrl,
                                        fit: BoxFit.cover,
                                        placeholder: (_, _) =>
                                            const ColoredBox(color: AppColors.cardDark),
                                        errorWidget: (_, _, _) =>
                                            const ColoredBox(color: AppColors.cardDark),
                                      ),
                                    ),
                                    Positioned(
                                      top: 8.h,
                                      left: 8.w,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 6.w,
                                          vertical: 2.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryDark
                                              .withValues(alpha: 0.72),
                                          borderRadius: BorderRadius.circular(8.r),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              movie.rating,
                                              style: TextStyle(
                                                color: AppColors.textWhite,
                                                fontSize: 11.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(width: 3.w),
                                            Icon(
                                              Icons.star,
                                              color: AppColors.yellow,
                                              size: 12.sp,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}