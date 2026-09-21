import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/features/profile/avatar_picker_bottom_sheet.dart';

class UpdateAvatarSection extends StatelessWidget {
  final int selectedAvatarId;
  final VoidCallback onTap;

  const UpdateAvatarSection({
    super.key,
    required this.selectedAvatarId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: CircleAvatar(
          radius: 55.r,
          backgroundColor: Colors.transparent,
          backgroundImage: AssetImage(
            AvatarPickerSheet.getAvatarPath(selectedAvatarId),
          ),
        ),
      ),
    );
  }
}
