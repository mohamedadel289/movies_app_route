import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/routes/app_routes.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0; // 0: Watch List, 1: History

  String _getAvatarPath(int avatarId) {
    const avatarPaths = [
      'assets/images/Avatar_one.png',
      'assets/images/Avatar_two.png',
      'assets/images/Avatar_three.png',
      'assets/images/Avatar_four.png',
      'assets/images/Avatar_five.png',
      'assets/images/Avatar_six.png',
      'assets/images/Avatar_Seven.png',
      'assets/images/Avatar_eight.png',
      'assets/images/Avatar_nine.png',
      'assets/images/Avatar_ten.png',
    ];
    final index = avatarId - 1;
    if (index >= 0 && index < avatarPaths.length) {
      return avatarPaths[index];
    }
    return avatarPaths[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: FirebaseServices.getUserStream(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.yellow),
              );
            }

            final data = snapshot.data?.data() ?? {};
            final String name = data['name'] ?? 'User';
            final int avatarId = data['avatarId'] ?? 1;
            final List<dynamic> watchList = data['watchlist'] ?? [];
            final List<dynamic> history = data['history'] ?? [];

            final currentList = _selectedTab == 0 ? watchList : history;

            return Column(
              children: [
                SizedBox(height: 20.h),

                // 1. Header (Avatar + Name + Counts)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Row(
                    children: [
                      Column(
                        children: [
                          CircleAvatar(
                            radius: 38.r,
                            backgroundColor: Colors.transparent,
                            backgroundImage: AssetImage(
                              _getAvatarPath(avatarId),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            name,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      _buildHeaderCount('${watchList.length}', 'Wish List'),
                      SizedBox(width: 32.w),
                      _buildHeaderCount('${history.length}', 'History'),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                // 2. Action Buttons (Edit Profile & Exit)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.yellow,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.updateProfile,
                            );
                          },
                          child: Text(
                            'Edit Profile',
                            style: TextStyle(
                              color: AppColors.primaryDark,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 14.w),
                      Expanded(
                        flex: 1,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                          onPressed: () async {
                            await FirebaseAuth.instance.signOut();
                            if (context.mounted) {
                              Navigator.pushReplacementNamed(context, '/login');
                            }
                          },
                          icon: const Icon(
                            Icons.exit_to_app,
                            color: Colors.white,
                            size: 18,
                          ),
                          label: Text(
                            'Exit',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24.h),

                // 3. Tabs (Watch List / History)
                Row(
                  children: [
                    _buildTabItem(
                      title: 'Watch List',
                      icon: Icons.format_list_bulleted,
                      index: 0,
                    ),
                    _buildTabItem(
                      title: 'History',
                      icon: Icons.folder,
                      index: 1,
                    ),
                  ],
                ),

                // 4. Movies Grid / Empty State
                Expanded(
                  child: currentList.isEmpty
                      ? Center(
                          child: Image.asset(
                            'assets/images/empty_box.png',
                            width: 130.w,
                          ),
                        )
                      : GridView.builder(
                          padding: EdgeInsets.all(12.r),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10.w,
                                mainAxisSpacing: 10.h,
                                childAspectRatio: 0.65,
                              ),
                          itemCount: currentList.length,
                          itemBuilder: (context, index) {
                            return _buildMovieCard(currentList[index]);
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderCount(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: TextStyle(fontSize: 14.sp, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildTabItem({
    required String title,
    required IconData icon,
    required int index,
  }) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? AppColors.yellow : Colors.transparent,
                width: 2.5,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected ? AppColors.yellow : Colors.white60,
                size: 18.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? AppColors.yellow : Colors.white60,
                  fontSize: 14.sp,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMovieCard(dynamic item) {
    final String poster = item['poster'] ?? '';
    final String rating = (item['rating'] ?? '0.0').toString();

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Stack(
        children: [
          Image.network(
            poster,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (_, __, ___) => Container(color: AppColors.cardDark),
          ),
          Positioned(
            top: 6.h,
            left: 6.w,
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
    );
  }
}
