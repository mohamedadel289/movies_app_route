import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/features/profile/profile_header.dart';
import 'package:movies_app/features/profile/update_profile_screen.dart';
import '/core/theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.h),

            // Top Profile Section
            // Top Profile Section
            ProfileHeader(
              onEditProfile: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UpdateProfileScreen(),
                  ),
                );
              },
              onExit: () {},
            ),
            SizedBox(height: 16.h),

            // Tabs
            TabBar(
              controller: _tabController,
              indicatorColor: AppColors.yellow,
              indicatorWeight: 3,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: AppColors.yellow,
              unselectedLabelColor: AppColors.textWhite,
              labelStyle: AppStyles.font14YellowMedium.copyWith(
                fontSize: 16.sp,
              ),
              tabs: const [
                Tab(icon: Icon(Icons.folder), text: 'Watch List'),
                Tab(icon: Icon(Icons.history), text: 'History'),
              ],
            ),

            // Tab Views Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_buildEmptyState(), _buildMovieGrid()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/empty_box.png', // اسم صورتك هنا
            width: 125.w,
            height: 125.h,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 16.h),
          Text(
            'No Movies Added Yet',
            style: AppStyles.font20White60Regular.copyWith(fontSize: 16.sp),
          ),
        ],
      ),
    );
  }

  // Movie Card Grid
  Widget _buildMovieGrid() {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      itemCount: 6,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Container(
            color: AppColors.cardDark,
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.movie_creation_outlined,
                    color: AppColors.textMuted,
                    size: 32.sp,
                  ),
                ),
                Positioned(
                  top: 6.h,
                  left: 6.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.yellow.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '7.7',
                          style: AppStyles.font14WhiteRegular.copyWith(
                            fontSize: 10.sp,
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Icon(Icons.star, color: AppColors.yellow, size: 10.sp),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
