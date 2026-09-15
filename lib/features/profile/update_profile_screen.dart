import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/theme/app_theme.dart';
import 'avatar_picker_bottom_sheet.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  int _selectedAvatarIndex = 1;
  final TextEditingController _nameController = TextEditingController(
    text: 'John Safwat',
  );
  final TextEditingController _phoneController = TextEditingController(
    text: '01200000000',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _openAvatarPicker() {
    AvatarPickerBottomSheet.show(
      context: context,
      selectedAvatarIndex: _selectedAvatarIndex,
      onAvatarSelected: (newIndex) {
        setState(() => _selectedAvatarIndex = newIndex);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.yellow),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Pick Avatar',
          style: AppStyles.font14YellowMedium.copyWith(fontSize: 16.sp),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              SizedBox(height: 20.h),

              // Current Avatar
              GestureDetector(
                onTap: _openAvatarPicker,
                child: CircleAvatar(
                  radius: 55.r,
                  backgroundColor: AppColors.cardDark,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/avatar_$_selectedAvatarIndex.png',
                      width: 110.r,
                      height: 110.r,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.person,
                        size: 60.sp,
                        color: AppColors.yellow,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 32.h),

              // Inputs
              _buildInputField(
                controller: _nameController,
                icon: Icons.person,
                hint: 'Name',
              ),
              SizedBox(height: 16.h),
              _buildInputField(
                controller: _phoneController,
                icon: Icons.phone,
                hint: 'Phone Number',
              ),

              SizedBox(height: 12.h),

              // Reset Password Link
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Reset Password',
                    style: AppStyles.font20WhiteSemiBold.copyWith(
                      fontSize: 14.sp,
                      color: AppColors.textWhite,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // Delete Account Button
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Delete Account',
                    style: AppStyles.font20WhiteSemiBold.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              // Update Data Button
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.yellow,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Update Data',
                    style: AppStyles.font20BlackSemiBold.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String hint,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: TextField(
        controller: controller,
        style: AppStyles.font14WhiteRegular,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppColors.textWhite, size: 20.sp),
          hintText: hint,
          hintStyle: AppStyles.font14WhiteRegular.copyWith(
            color: AppColors.textMuted,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14.h),
        ),
      ),
    );
  }
}
