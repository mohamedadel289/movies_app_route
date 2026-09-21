import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/theme/app_theme.dart';
import 'package:easy_localization/easy_localization.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: onItemTapped,
          backgroundColor: AppColors.cardDark,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: [
            _buildNavItem('assets/icons/home.svg', 0, 'home'.tr()),
            _buildNavItem('assets/icons/search.svg', 1, 'search'.tr()),
            _buildNavItem('assets/icons/explore.svg', 2, 'browse'.tr()),
            _buildNavItem('assets/icons/profile.svg', 3, 'profile'.tr()),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
    String iconPath,
    int index,
    String label,
  ) {
    final bool isSelected = selectedIndex == index;
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        iconPath,
        width: 24.r,
        height: 24.r,
        colorFilter: ColorFilter.mode(
          isSelected ? AppColors.yellow : AppColors.textWhite,
          BlendMode.srcIn,
        ),
      ),
      label: label,
    );
  }
}
