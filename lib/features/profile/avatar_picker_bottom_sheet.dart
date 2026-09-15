import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/theme/app_theme.dart';

class AvatarPickerBottomSheet extends StatelessWidget {
  final int selectedAvatarIndex;
  final ValueChanged<int> onAvatarSelected;

  const AvatarPickerBottomSheet({
    super.key,
    required this.selectedAvatarIndex,
    required this.onAvatarSelected,
  });

  static void show({
    required BuildContext context,
    required int selectedAvatarIndex,
    required ValueChanged<int> onAvatarSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => AvatarPickerBottomSheet(
        selectedAvatarIndex: selectedAvatarIndex,
        onAvatarSelected: onAvatarSelected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 9,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 14.w,
          mainAxisSpacing: 14.h,
        ),
        itemBuilder: (context, index) {
          final avatarNum = index + 1;
          final isSelected = selectedAvatarIndex == avatarNum;

          return GestureDetector(
            onTap: () {
              onAvatarSelected(avatarNum);
              Navigator.pop(context);
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.yellow.withValues(alpha: 0.3)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: isSelected ? AppColors.yellow : Colors.transparent,
                  width: 2.w,
                ),
              ),
              padding: EdgeInsets.all(4.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.asset(
                  'assets/images/avatar_$avatarNum.png',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.person, size: 40.sp, color: AppColors.yellow),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
