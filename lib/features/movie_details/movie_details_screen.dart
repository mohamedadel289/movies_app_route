import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/models/movie.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import '../../core/theme/app_theme.dart';
import 'movie_details_header.dart';

class MovieDetailsScreen extends StatefulWidget {
  final Movie movie;

  const MovieDetailsScreen({super.key, required this.movie});

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  @override
  void initState() {
    super.initState();
    FirebaseServices.addToHistory({
      'id': widget.movie.id.toString(),
      'title': widget.movie.title,
      'poster': widget.movie.posterUrl,
      'rating': widget.movie.rating,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MovieDetailsHeader(
              movie: widget.movie,
              onWatchPressed: () {},
              onPlayPressed: () {},
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24.h),

                  // Screen Shots
                  _buildSectionTitle('Screen Shots'),
                  SizedBox(height: 12.h),
                  _buildScreenshotCard(),
                  SizedBox(height: 10.h),
                  _buildScreenshotCard(),
                  SizedBox(height: 10.h),
                  _buildScreenshotCard(),

                  SizedBox(height: 24.h),

                  // Similar Movies (2 Columns Grid)
                  _buildSectionTitle('Similar'),
                  SizedBox(height: 12.h),
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                      childAspectRatio: 0.68,
                    ),
                    itemBuilder: (context, index) =>
                        _buildSimilarMovieCard('7.7'),
                  ),

                  SizedBox(height: 24.h),

                  // Summary
                  _buildSectionTitle('Summary'),
                  SizedBox(height: 8.h),
                  Text(
                    'Following the events of Spider-Man No Way Home, Doctor Strange unwittingly casts a forbidden spell that accidentally opens up the multiverse. With help from Wong and Scarlet Witch, Strange confronts various versions of himself as well as teaming up with the young America Chavez while traveling through various realities and working to restore reality as he knows it. Along the way, Strange and his allies realize they must take on a powerful new adversary who seeks to take over the multiverse. —Blazer346',
                    style: AppStyles.font14WhiteRegular.copyWith(
                      color: AppColors.textGrey,
                      height: 1.45,
                      fontSize: 12.sp,
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Cast
                  _buildSectionTitle('Cast'),
                  SizedBox(height: 12.h),
                  _buildCastItem('Hayley Atwell', 'Captain Carter'),
                  SizedBox(height: 10.h),
                  _buildCastItem(
                    'Elizabeth Olsen',
                    'Wanda Maximoff / The Scarlet Witch',
                  ),
                  SizedBox(height: 10.h),
                  _buildCastItem('Rachel McAdams', 'Dr. Christine Palmer'),
                  SizedBox(height: 10.h),
                  _buildCastItem('Charlize Theron', 'Clea'),

                  SizedBox(height: 24.h),

                  // Genres
                  _buildSectionTitle('Genres'),
                  SizedBox(height: 12.h),
                  Wrap(
                    spacing: 10.w,
                    runSpacing: 10.h,
                    children: [
                      _buildGenreChip('Action'),
                      _buildGenreChip('Sci-Fi'),
                      _buildGenreChip('Adventure'),
                      _buildGenreChip('Fantasy'),
                      _buildGenreChip('Horror'),
                    ],
                  ),

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppStyles.font20WhiteSemiBold.copyWith(fontSize: 18.sp),
    );
  }

  Widget _buildScreenshotCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        height: 135.h,
        width: double.infinity,
        color: AppColors.cardDark,
        child: Icon(Icons.image, size: 40.sp, color: AppColors.textMuted),
      ),
    );
  }

  Widget _buildSimilarMovieCard(String rating) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        color: AppColors.cardDark,
        child: Stack(
          children: [
            Center(
              child: Icon(
                Icons.movie_outlined,
                size: 36.sp,
                color: AppColors.textMuted,
              ),
            ),
            Positioned(
              top: 8.h,
              left: 8.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: AppColors.primaryDark.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      rating,
                      style: AppStyles.font14WhiteRegular.copyWith(
                        fontSize: 10.sp,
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

  Widget _buildCastItem(String name, String character) {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Container(
              width: 50.w,
              height: 50.h,
              color: AppColors.primaryDark,
              child: Icon(
                Icons.person,
                color: AppColors.textMuted,
                size: 28.sp,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name : $name',
                  style: AppStyles.font14WhiteRegular.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Character : $character',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.font14WhiteRegular.copyWith(
                    color: AppColors.textGrey,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenreChip(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Text(
        label,
        style: AppStyles.font14WhiteRegular.copyWith(fontSize: 12.sp),
      ),
    );
  }
}
