import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/models/movie.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:easy_localization/easy_localization.dart';

class CastItemCard extends StatelessWidget {
  final CastMember actor;

  const CastItemCard({super.key, required this.actor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: SizedBox(
              width: 50.w,
              height: 50.h,
              child: actor.urlSmallImage.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: actor.urlSmallImage,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => Container(
                        color: AppColors.primaryDark,
                        child: Icon(
                          Icons.person,
                          color: AppColors.textMuted,
                          size: 28.sp,
                        ),
                      ),
                    )
                  : Container(
                      color: AppColors.primaryDark,
                      child: Icon(
                        Icons.person,
                        color: AppColors.textMuted,
                        size: 28.sp,
                      ),
                    ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${'name'.tr()} : ${actor.name}',
                  style: AppStyles.font14WhiteRegular.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${'character'.tr()} : ${actor.characterName}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.font14WhiteRegular.copyWith(
                    color: AppColors.textGrey,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
