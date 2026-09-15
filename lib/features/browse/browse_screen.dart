import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/dummy/dummy_movies.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/movies_grid.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  String _selectedCategory = DummyMovies.categories.first;

  @override
  Widget build(BuildContext context) {
    final movies = DummyMovies.byCategory(_selectedCategory);

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
              child: Text('Browse', style: AppStyles.font20WhiteSemiBold),
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: 40.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                scrollDirection: Axis.horizontal,
                itemCount: DummyMovies.categories.length,
                separatorBuilder: (_, _) => SizedBox(width: 10.w),
                itemBuilder: (context, index) {
                  final category = DummyMovies.categories[index];
                  return _CategoryChip(
                    label: category,
                    isSelected: category == _selectedCategory,
                    onTap: () {
                      setState(() => _selectedCategory = category);
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(child: MoviesGrid(movies: movies)),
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
