import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_theme.dart';

class ProfileHeader extends StatelessWidget {
  final VoidCallback onEditProfile;
  final VoidCallback onExit;

  const ProfileHeader({
    super.key,
    required this.onEditProfile,
    required this.onExit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          // Row: Avatar + Name & Counters
          Row(
            children: [
              Column(
                children: [
                  CircleAvatar(
                    radius: 40.r,
                    backgroundColor: AppColors.cardDark,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/avatar_1.png',
                        width: 80.r,
                        height: 80.r,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.person,
                          size: 45.r,
                          color: AppColors.yellow,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'John Safwat',
                    style: AppStyles.font20WhiteSemiBold.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              _buildCounter('12', 'Wish List'),
              SizedBox(width: 32.w),
              _buildCounter('10', 'History'),
              SizedBox(width: 16.w),
            ],
          ),
          SizedBox(height: 20.h),

          // Action Buttons: Edit Profile & Exit
          Row(
            children: [
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 44.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.yellow,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    onPressed: onEditProfile,

                    child: Text(
                      'Edit Profile',

                      style: AppStyles.font20BlackSemiBold.copyWith(
                        fontSize: 15.sp,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                flex: 1,
                child: SizedBox(
                  height: 44.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    onPressed: onExit,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Exit',
                          style: AppStyles.font20WhiteSemiBold.copyWith(
                            fontSize: 15.sp,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.exit_to_app,
                          color: AppColors.textWhite,
                          size: 18.sp,
                        ),
                      ],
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

  Widget _buildCounter(String count, String label) {
    return Column(
      children: [
        Text(count, style: AppStyles.font24WhiteBold.copyWith(fontSize: 22.sp)),
        SizedBox(height: 4.h),
        Text(
          label,
          style: AppStyles.font14WhiteRegular.copyWith(
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }
}
