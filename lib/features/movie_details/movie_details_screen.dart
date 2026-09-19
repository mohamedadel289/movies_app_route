import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/api/api_service.dart';
import 'package:movies_app/core/models/movie.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import 'package:movies_app/features/movie_details/cast_item_card.dart';
import 'package:movies_app/features/movie_details/genre_chip.dart';
import 'package:movies_app/features/movie_details/movie_details_header.dart';
import 'package:movies_app/features/movie_details/screenshot_card.dart';
import 'package:movies_app/features/movie_details/similar_movie_card.dart';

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
    } catch (_) {
      if (mounted) {
        setState(() => isLoadingDetails = false);
      }
    }
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppStyles.font20WhiteSemiBold.copyWith(fontSize: 18.sp),
    );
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
                        child: ScreenshotCard(imageUrl: url),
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

                  // Similar Movies
                  if (similarMovies.isNotEmpty) ...[
                    _buildSectionTitle('Similar'),
                    SizedBox(height: 12.h),
                    GridView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: similarMovies.length > 4
                          ? 4
                          : similarMovies.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.h,
                        childAspectRatio: 0.68,
                      ),
                      itemBuilder: (context, index) =>
                          SimilarMovieCard(movie: similarMovies[index]),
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
                        child: CastItemCard(actor: actor),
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
                          .map((g) => GenreChip(label: g))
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
}
