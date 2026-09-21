import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies_app/core/api/api_service.dart';
import 'package:movies_app/core/models/movie.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/empty_movies_view.dart';
import '../../core/widgets/movies_grid.dart';
import 'package:easy_localization/easy_localization.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ApiService _apiService = ApiService();
  Future<List<Movie>>? _resultsFuture;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
              child: Text('search'.tr(), style: AppStyles.font20WhiteSemiBold),
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _buildSearchField(),
            ),
            SizedBox(height: 8.h),
            Expanded(
              child: FutureBuilder<List<Movie>>(
                future: _resultsFuture,
                builder: (context, snapshot) {
                  if (_searchController.text.trim().isEmpty) {
                    return const EmptyMoviesView();
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(color: AppColors.yellow),
                    );
                  }
                  if (snapshot.hasError || snapshot.data?.isEmpty != false) {
                    return const EmptyMoviesView();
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
        onChanged: (value) {
          setState(() {
            _resultsFuture = value.trim().isEmpty
                ? null
                : _apiService.getMovies(queryTerm: value.trim(), limit: 20);
          });
        },
        style: AppStyles.font15WhiteRegularRoboto,
        cursorColor: AppColors.yellow,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          hintText: 'search_hint'.tr(),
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
          prefixIconConstraints: BoxConstraints(
            minWidth: 46.w,
            minHeight: 46.h,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 14.h),
        ),
      ),
    );
  }
}
