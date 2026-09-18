import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/models/movie.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import '../../core/theme/app_theme.dart';

class MovieDetailsHeader extends StatelessWidget {
  final VoidCallback onWatchPressed;
  final VoidCallback onPlayPressed;
  final Movie movie;

  const MovieDetailsHeader({
    super.key,
    required this.onWatchPressed,
    required this.onPlayPressed,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    // تحديد رابط الصورة الأفضل جودة مع وجود بدائل
    final String imageUrl = movie.largeCoverImage.isNotEmpty
        ? movie.largeCoverImage
        : movie.posterUrl;

    return Column(
      children: [
        // Top Poster with Buttons
        Stack(
          children: [
            Container(
              height: 440.h,
              width: double.infinity,
              color: AppColors.cardDark,
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (_, _) => const ColoredBox(color: AppColors.cardDark),
                errorWidget: (_, _, _) => Container(
                  color: AppColors.cardDark,
                  child: Icon(
                    Icons.movie_creation_outlined,
                    size: 70.sp,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            // Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.6),
                      Colors.transparent,
                      AppColors.primaryDark.withValues(alpha: 0.8),
                      AppColors.primaryDark,
                    ],
                    stops: const [0.0, 0.45, 0.8, 1.0],
                  ),
                ),
              ),
            ),
            // Top Nav Icons
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: AppColors.textWhite,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                      stream: FirebaseServices.getUserStream(),
                      builder: (context, snapshot) {
                        final data = snapshot.data?.data() ?? {};
                        final List watchlist = data['watchlist'] ?? [];

                        final bool isFavorite = watchlist.any(
                          (m) => m['id'] == movie.id.toString(),
                        );

                        return IconButton(
                          icon: Icon(
                            isFavorite ? Icons.bookmark : Icons.bookmark_border,
                            color: isFavorite ? AppColors.yellow : Colors.white,
                            size: 28,
                          ),
                          onPressed: () async {
                            await FirebaseServices.toggleWatchlist({
                              'id': movie.id.toString(),
                              'title': movie.title,
                              'poster': movie.posterUrl,
                              'rating': movie.rating,
                            });
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            // Center Yellow Play Button
            Positioned.fill(
              child: Center(
                child: GestureDetector(
                  onTap: onPlayPressed,
                  child: Container(
                    width: 64.r,
                    height: 64.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.yellow,
                      border: Border.all(color: Colors.white, width: 3.w),
                    ),
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 44.sp,
                    ),
                  ),
                ),
              ),
            ),
            // Movie Title & Year (Dynamic Data)
            Positioned(
              left: 20.w,
              right: 20.w,
              bottom: 12.h,
              child: Column(
                children: [
                  Text(
                    movie.title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.font24WhiteBold.copyWith(
                      fontSize: 18.sp,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    movie.year.isNotEmpty ? movie.year : 'N/A',
                    style: AppStyles.font14WhiteRegular.copyWith(
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              SizedBox(height: 12.h),
              // Watch Button
              SizedBox(
                width: double.infinity,
                height: 46.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  onPressed: onWatchPressed,
                  child: Text(
                    'Watch',
                    style: AppStyles.font20WhiteSemiBold.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              // Stats Row (Likes/Count, Duration, Rating)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatBadge(Icons.favorite, AppColors.yellow, '15'),
                  _buildStatBadge(
                    Icons.access_time_filled,
                    AppColors.yellow,
                    movie.runtime > 0 ? '${movie.runtime} m' : 'N/A',
                  ),
                  _buildStatBadge(Icons.star, AppColors.yellow, movie.rating),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatBadge(IconData icon, Color iconColor, String text) {
    return Container(
      width: 95.w,
      height: 38.h,
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 18.sp),
          SizedBox(width: 8.w),
          Text(
            text,
            style: AppStyles.font14WhiteRegular.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}