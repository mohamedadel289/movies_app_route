import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/UiUtils.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';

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

  final List<String> _avatarPaths = const [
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

  String _getAvatarPath(int avatarId) {
    final index = avatarId - 1;
    if (index >= 0 && index < _avatarPaths.length) {
      return _avatarPaths[index];
    }
    return _avatarPaths[0];
  }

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
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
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
                    itemCount: _avatarPaths.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 14.w,
                      mainAxisSpacing: 14.h,
                    ),
                    itemBuilder: (context, index) {
                      final avatarIndex = index + 1;
                      final isSelected = _selectedAvatarId == avatarIndex;

                      return GestureDetector(
                        onTap: () {
                          setState(() => _selectedAvatarId = avatarIndex);
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: EdgeInsets.all(6.r),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.yellow.withValues(alpha: 0.25)
                                : Colors.black26,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.yellow
                                  : Colors.transparent,
                              width: 2.5,
                            ),
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              _avatarPaths[index],
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 12.h),
                ],
              ),
            );
          },
        );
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

            Center(
              child: GestureDetector(
                onTap: _showAvatarPickerSheet,
                child: CircleAvatar(
                  radius: 55.r,
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage(
                    _getAvatarPath(_selectedAvatarId),
                  ),
                ),
              ),
            ),

            SizedBox(height: 36.h),

            _buildInputField(
              controller: _nameController,
              hint: 'John Safwat',
              icon: Icons.person,
            ),

            SizedBox(height: 16.h),

            _buildInputField(
              controller: _phoneController,
              hint: '01200000000',
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),

            SizedBox(height: 14.h),

            // رابط إعادة تعيين كلمة المرور
            GestureDetector(
              onTap: () async {
                if (_userEmail.isNotEmpty) {
                  try {
                    await FirebaseServices.forgetPassword(email: _userEmail);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Password reset email sent successfully',
                          ),
                        ),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      UiUtils.showErrorMessage('Error sending reset email');
                    }
                  }
                }
              },
              child: Text(
                'Reset Password',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            SizedBox(height: 100.h),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                onPressed: () async {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => const Center(
                      child: CircularProgressIndicator(color: AppColors.yellow),
                    ),
                  );

                  try {
                    await FirebaseServices.deleteAccount();
                    if (context.mounted) {
                      Navigator.pop(context);
                      Navigator.of(
                        context,
                      ).pushNamedAndRemoveUntil('/login', (route) => false);
                    }
                  } catch (e) {
                    if (context.mounted) {
                      Navigator.pop(context);
                      UiUtils.showErrorMessage('Failed to delete account');
                    }
                  }
                },
                child: Text(
                  'Delete Account',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            SizedBox(height: 14.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.yellow,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                onPressed: _isLoading
                    ? null
                    : () async {
                        setState(() => _isLoading = true);
                        try {
                          await FirebaseServices.updateProfile(
                            name: _nameController.text.trim(),
                            phone: _phoneController.text.trim(),
                            avatarId: _selectedAvatarId,
                          );
                          if (context.mounted) {
                            Navigator.pop(context);
                          }
                        } catch (e) {
                          if (context.mounted) {
                            UiUtils.showErrorMessage(
                              'Failed to update profile',
                            );
                          }
                        } finally {
                          if (mounted) setState(() => _isLoading = false);
                        }
                      },
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.black,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        'Update Data',
                        style: TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF282A28),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(color: Colors.white, fontSize: 15.sp),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white70, size: 20.sp),
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white38, fontSize: 14.sp),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            vertical: 14.h,
            horizontal: 16.w,
          ),
        ),
      ),
    );
  }
}
