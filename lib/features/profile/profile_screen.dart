import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:movies_app/features/profile/profile_header_details.dart';
import 'package:movies_app/features/profile/profile_movie_card.dart';
import 'package:movies_app/features/profile/profile_tabs_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0;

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
            final String name = data['name'] ?? 'default_user'.tr();
            final int avatarId = data['avatarId'] ?? 1;
            final List<dynamic> watchList = data['watchlist'] ?? [];
            final List<dynamic> history = data['history'] ?? [];
            final currentList = _selectedTab == 0 ? watchList : history;

            return Column(
              children: [
                SizedBox(height: 20.h),
                ProfileHeader(
                  name: name,
                  avatarId: avatarId,
                  watchListCount: watchList.length,
                  historyCount: history.length,
                ),
                SizedBox(height: 24.h),
                ProfileTabsBar(
                  selectedTab: _selectedTab,
                  onTabSelected: (index) =>
                      setState(() => _selectedTab = index),
                ),
                Expanded(
                  child: currentList.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/empty_box.png',
                                width: 130.w,
                              ),
                              SizedBox(height: 12.h),
                              Text(
                                'no_movies_yet'.tr(),
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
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
                            return ProfileMovieCard(item: currentList[index]);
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
}
