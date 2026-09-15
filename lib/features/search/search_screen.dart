import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/dummy/dummy_movies.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/empty_movies_view.dart';
import '../../core/widgets/movies_grid.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text;
    final results = DummyMovies.search(query);
    final showEmptyState = query.trim().isEmpty || results.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
              child: Text('Search', style: AppStyles.font20WhiteSemiBold),
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _buildSearchField(),
            ),
            SizedBox(height: 8.h),
            Expanded(
              child: showEmptyState
                  ? const EmptyMoviesView()
                  : MoviesGrid(movies: results),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(25.r),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        style: AppStyles.font15WhiteRegularRoboto,
        cursorColor: AppColors.yellow,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          hintText: 'Search',
          hintStyle: AppStyles.font15WhiteRegularRoboto.copyWith(
            color: AppColors.textGrey,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
            child: SvgPicture.asset(
              'assets/icons/search.svg',
              width: 18.r,
              height: 18.r,
            ),
          ),
          prefixIconConstraints: BoxConstraints(minWidth: 46.w, minHeight: 46.h),
          contentPadding: EdgeInsets.symmetric(vertical: 14.h),
        ),
      ),
    );
  }
}
