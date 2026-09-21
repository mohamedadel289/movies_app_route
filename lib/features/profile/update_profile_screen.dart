import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/routes/app_routes.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/UiUtils.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import 'package:movies_app/features/profile/avatar_picker_bottom_sheet.dart';
import 'package:movies_app/features/profile/profile_text_field.dart';
import 'package:movies_app/features/profile/update_avatar_section.dart';
import 'package:movies_app/features/profile/update_profile_actions.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  int _selectedAvatarId = 1;
  bool _isLoading = false;
  String _userEmail = '';

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _loadCurrentUserData();
  }

  Future<void> _loadCurrentUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();
    if (doc.exists && doc.data() != null) {
      final data = doc.data()!;
      if (mounted) {
        setState(() {
          _nameController.text = data['name'] ?? '';
          _phoneController.text = data['phone'] ?? '';
          _selectedAvatarId = data['avatarId'] ?? 1;
          _userEmail = data['email'] ?? '';
        });
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _showAvatarPickerSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF212121),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => AvatarPickerSheet(
        selectedAvatarId: _selectedAvatarId,
        onAvatarSelected: (newId) => setState(() => _selectedAvatarId = newId),
      ),
    );
  }

  Future<void> _handlePasswordReset() async {
    if (_userEmail.isEmpty) return;
    try {
      await FirebaseServices.forgetPassword(email: _userEmail);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('reset_email_sent'.tr())));
      }
    } catch (_) {
      if (mounted) UiUtils.showErrorMessage('error_reset_email'.tr());
    }
  }

  Future<void> _handleDeleteAccount() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: AppColors.yellow),
      ),
    );

    try {
      await FirebaseServices.deleteAccount();
      if (mounted) {
        Navigator.pop(context);
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
      }
    } catch (_) {
      if (mounted) {
        Navigator.pop(context);
        UiUtils.showErrorMessage('delete_account_failed'.tr());
      }
    }
  }

  Future<void> _handleUpdateProfile() async {
    setState(() => _isLoading = true);
    try {
      await FirebaseServices.updateProfile(
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        avatarId: _selectedAvatarId,
      );
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) UiUtils.showErrorMessage('update_profile_failed'.tr());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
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
          'pick_avatar'.tr(),
          style: TextStyle(
            color: AppColors.yellow,
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            UpdateAvatarSection(
              selectedAvatarId: _selectedAvatarId,
              onTap: _showAvatarPickerSheet,
            ),
            SizedBox(height: 36.h),
            ProfileTextField(
              controller: _nameController,
              hint: 'name_hint'.tr(),
              icon: Icons.person,
            ),
            SizedBox(height: 16.h),
            ProfileTextField(
              controller: _phoneController,
              hint: 'phone_hint'.tr(),
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 14.h),
            GestureDetector(
              onTap: _handlePasswordReset,
              child: Text(
                'reset_password'.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(height: 100.h),
            UpdateProfileActions(
              isLoading: _isLoading,
              onDeleteAccount: _handleDeleteAccount,
              onUpdateProfile: _handleUpdateProfile,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
