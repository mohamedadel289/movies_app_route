import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/theme/app_theme.dart';

class ScreenshotCard extends StatelessWidget {
  final String imageUrl;

  const ScreenshotCard({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14.r),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: 165.h,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (_, _) => Container(
          height: 165.h,
          color: AppColors.cardDark,
          child: const Center(
            child: CircularProgressIndicator(color: AppColors.yellow),
          ),
        ),
        errorWidget: (_, _, _) => Container(
          height: 165.h,
          color: AppColors.cardDark,
          child: Icon(
            Icons.broken_image,
            size: 40.sp,
            color: AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
