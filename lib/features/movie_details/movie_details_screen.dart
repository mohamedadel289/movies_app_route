import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/api/api_service.dart';
import 'package:movies_app/core/models/movie.dart';
import 'package:movies_app/core/routes/app_routes.dart';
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
  final ApiService _apiService = ApiService();
  late Movie currentMovie;
  List<Movie> similarMovies = [];
  bool isLoadingDetails = true;

  @override
  void initState() {
    super.initState();
    currentMovie = widget.movie;

    FirebaseServices.addToHistory({
      'id': widget.movie.id.toString(),
      'title': widget.movie.title,
      'poster': widget.movie.posterUrl,
      'rating': widget.movie.rating,
    });

    _loadDetailsAndSuggestions();
  }

  Future<void> _loadDetailsAndSuggestions() async {
    try {
      final results = await Future.wait([
        _apiService.getMovieDetails(widget.movie.id),
        _apiService.getMovieSuggestions(widget.movie.id),
      ]);

      if (mounted) {
        setState(() {
          currentMovie = results[0] as Movie;
          similarMovies = results[1] as List<Movie>;
          isLoadingDetails = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoadingDetails = false;
        });
      }
    }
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
              movie: currentMovie,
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
                  if (currentMovie.screenshots.isNotEmpty) ...[
                    _buildSectionTitle('Screen Shots'),
                    SizedBox(height: 12.h),
                    ...currentMovie.screenshots.map(
                      (url) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: _buildScreenshotCard(url),
                      ),
                    ),
                    SizedBox(height: 14.h),
                  ] else if (isLoadingDetails) ...[
                    _buildSectionTitle('Screen Shots'),
                    SizedBox(height: 12.h),
                    const Center(
                      child: CircularProgressIndicator(color: AppColors.yellow),
                    ),
                    SizedBox(height: 14.h),
                  ],

                  // Similar Movies (2 Columns Grid)
                  if (similarMovies.isNotEmpty) ...[
                    _buildSectionTitle('Similar'),
                    SizedBox(height: 12.h),
                    GridView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: similarMovies.length > 4 ? 4 : similarMovies.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.h,
                        childAspectRatio: 0.68,
                      ),
                      itemBuilder: (context, index) =>
                          _buildSimilarMovieCard(similarMovies[index]),
                    ),
                    SizedBox(height: 24.h),
                  ],

                  // Summary
                  _buildSectionTitle('Summary'),
                  SizedBox(height: 8.h),
                  Text(
                    currentMovie.summary.isNotEmpty
                        ? currentMovie.summary
                        : 'No summary available for this movie.',
                    style: AppStyles.font14WhiteRegular.copyWith(
                      color: AppColors.textGrey,
                      height: 1.45,
                      fontSize: 12.sp,
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Cast
                  if (currentMovie.cast.isNotEmpty) ...[
                    _buildSectionTitle('Cast'),
                    SizedBox(height: 12.h),
                    ...currentMovie.cast.map(
                      (actor) => Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: _buildCastItem(actor),
                      ),
                    ),
                    SizedBox(height: 14.h),
                  ],

                  // Genres
                  if (currentMovie.genres.isNotEmpty) ...[
                    _buildSectionTitle('Genres'),
                    SizedBox(height: 12.h),
                    Wrap(
                      spacing: 10.w,
                      runSpacing: 10.h,
                      children: currentMovie.genres
                          .map((g) => _buildGenreChip(g))
                          .toList(),
                    ),
                  ],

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

  Widget _buildScreenshotCard(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14.r),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: 165.h,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (_, _) => Container(
          height: 165.h,
          color: AppColors.cardDark,
          child: const Center(
            child: CircularProgressIndicator(color: AppColors.yellow),
          ),
        ),
        errorWidget: (_, _, _) => Container(
          height: 165.h,
          color: AppColors.cardDark,
          child: Icon(Icons.broken_image, size: 40.sp, color: AppColors.textMuted),
        ),
      ),
    );
  }

  Widget _buildSimilarMovieCard(Movie movie) {
    return GestureDetector(
      onTap: () {
        Navigator.pushReplacementNamed(
          context,
          AppRoutes.movieDetails,
          arguments: movie,
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          color: AppColors.cardDark,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: movie.posterUrl,
                fit: BoxFit.cover,
                placeholder: (_, _) => const ColoredBox(color: AppColors.cardDark),
                errorWidget: (_, _, _) => Center(
                  child: Icon(Icons.movie_outlined, size: 36.sp, color: AppColors.textMuted),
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
                        movie.rating,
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
      ),
    );
  }

  Widget _buildCastItem(CastMember actor) {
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
            child: SizedBox(
              width: 50.w,
              height: 50.h,
              child: actor.urlSmallImage.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: actor.urlSmallImage,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => Container(
                        color: AppColors.primaryDark,
                        child: Icon(Icons.person, color: AppColors.textMuted, size: 28.sp),
                      ),
                    )
                  : Container(
                      color: AppColors.primaryDark,
                      child: Icon(Icons.person, color: AppColors.textMuted, size: 28.sp),
                    ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name : ${actor.name}',
                  style: AppStyles.font14WhiteRegular.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Character : ${actor.characterName}',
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