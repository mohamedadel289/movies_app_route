import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/api/api_service.dart';
import 'package:movies_app/core/models/movie.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/movies_grid.dart';
import 'package:easy_localization/easy_localization.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  static const categories = ['Action', 'Adventure', 'Animation', 'Biography'];
  final ApiService _apiService = ApiService();
  String _selectedCategory = categories.first;
  late Future<List<Movie>> _moviesFuture;

  @override
  void initState() {
    super.initState();
    _moviesFuture = _apiService.getMovies(genre: _selectedCategory, limit: 20);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
              child: Text('browse'.tr(), style: AppStyles.font20WhiteSemiBold),
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: 40.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, _) => SizedBox(width: 10.w),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return _CategoryChip(
                    // ن
                    label: category.toLowerCase().tr(),
                    isSelected: category == _selectedCategory,
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                        _moviesFuture = _apiService.getMovies(
                          genre: category,
                          limit: 20,
                        );
                      });
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: FutureBuilder<List<Movie>>(
                future: _moviesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: AppColors.yellow),
                    );
                  }
                  if (snapshot.hasError || snapshot.data?.isEmpty != false) {
                    return Center(
                      child: Text(
                        snapshot.hasError
                            ? 'failed_load_movies'.tr()
                            : 'no_movies_available'.tr(),
                        style: AppStyles.font14WhiteRegular,
                      ),
                    );
                  }
                  return MoviesGrid(movies: snapshot.data!);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.yellow : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColors.yellow, width: 1.5),
        ),
        child: Text(
          label,
          style: isSelected
              ? AppStyles.font14WhiteRegular.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                )
              : AppStyles.font14YellowMedium.copyWith(fontSize: 16.sp),
        ),
      ),
    );
  }
}
