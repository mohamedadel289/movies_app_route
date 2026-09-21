import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/routes/app_routes.dart';
import 'package:movies_app/core/theme/app_theme.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final int avatarId;
  final int watchListCount;
  final int historyCount;

  const ProfileHeader({
    super.key,
    required this.name,
    required this.avatarId,
    required this.watchListCount,
    required this.historyCount,
  });

  String _getAvatarPath(int id) {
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
    final index = id - 1;
    return (index >= 0 && index < avatarPaths.length)
        ? avatarPaths[index]
        : avatarPaths[0];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          Row(
            children: [
              Column(
                children: [
                  CircleAvatar(
                    radius: 38.r,
                    backgroundColor: Colors.transparent,
                    backgroundImage: AssetImage(_getAvatarPath(avatarId)),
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
              _buildHeaderCount('$watchListCount', 'watch_list'.tr()),
              SizedBox(width: 32.w),
              _buildHeaderCount('$historyCount', 'history'.tr()),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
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
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.updateProfile),
                  child: Text(
                    'edit_profile'.tr(),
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
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    }
                  },
                  icon: const Icon(
                    Icons.exit_to_app,
                    color: Colors.white,
                    size: 18,
                  ),
                  label: Text(
                    'exit'.tr(),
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
        ],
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
}
