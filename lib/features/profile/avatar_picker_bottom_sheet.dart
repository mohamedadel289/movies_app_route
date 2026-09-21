import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/theme/app_theme.dart';

class AvatarPickerSheet extends StatelessWidget {
  final int selectedAvatarId;
  final ValueChanged<int> onAvatarSelected;

  static const List<String> avatarPaths = [
    'assets/images/Avatar_one.png',
    'assets/images/Avatar_two.png',
    'assets/images/Avatar_three.png',
    'assets/images/Avatar_four.png',
    'assets/images/Avatar_five.png',
    'assets/images/Avatar_six.png',
    'assets/images/Avatar_Seven.png',
    'assets/images/Avatar_eight.png',
    'assets/images/Avatar_nine.png',
  ];

  const AvatarPickerSheet({
    super.key,
    required this.selectedAvatarId,
    required this.onAvatarSelected,
  });

  static String getAvatarPath(int avatarId) {
    final index = avatarId - 1;
    if (index >= 0 && index < avatarPaths.length) {
      return avatarPaths[index];
    }
    return avatarPaths[0];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 16.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: avatarPaths.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 14.w,
              mainAxisSpacing: 14.h,
            ),
            itemBuilder: (context, index) {
              final avatarIndex = index + 1;
              final isSelected = selectedAvatarId == avatarIndex;

              return GestureDetector(
                onTap: () {
                  onAvatarSelected(avatarIndex);
                  Navigator.pop(context);
                },
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.yellow.withValues(alpha: 0.25)
                        : Colors.black26,
                    border: Border.all(
                      color: isSelected ? AppColors.yellow : Colors.transparent,
                      width: 2.5,
                    ),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: ClipOval(
                    child: Image.asset(avatarPaths[index], fit: BoxFit.contain),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }
}
