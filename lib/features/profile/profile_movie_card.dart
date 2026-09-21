import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/models/movie.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/features/movie_details/movie_details_screen.dart';

class ProfileMovieCard extends StatelessWidget {
  final dynamic item;

  const ProfileMovieCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final String poster = item['poster'] ?? item['posterUrl'] ?? '';
    final String rating = (item['rating'] ?? '0.0').toString();

    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: () {
        final movie = Movie(
          id: int.tryParse(item['id'].toString()) ?? 0,
          title: item['title'] ?? '',
          posterUrl: poster,
          rating: rating,
          category: item['category'] ?? '',
          franchise: item['franchise'] ?? '',
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailsScreen(movie: movie),
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: Stack(
          children: [
            Image.network(
              poster,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: (_, __, ___) =>
                  Container(color: AppColors.cardDark),
            ),
            PositionedDirectional(
              top: 6.h,
              start: 6.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      rating,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Icon(Icons.star, color: AppColors.yellow, size: 10.sp),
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
