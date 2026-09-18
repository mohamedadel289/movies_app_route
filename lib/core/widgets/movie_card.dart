import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/movie.dart';
import '../theme/app_theme.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/movie_details',
          arguments: movie,
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppColors.cardDark),
            CachedNetworkImage(
              imageUrl: movie.posterUrl,
              fit: BoxFit.cover,
              placeholder: (_, _) => const ColoredBox(color: AppColors.cardDark),
              errorWidget: (_, _, _) => Icon(
                Icons.movie_outlined,
                color: AppColors.textMuted,
                size: 36.sp,
              ),
            ),
            Positioned(
              top: 10.h,
              left: 8.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: AppColors.primaryDark.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      movie.rating,
                      style: AppStyles.font14WhiteRegular.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Icon(Icons.star, color: AppColors.yellow, size: 12.sp),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
