import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/UiUtils.dart';
import 'package:movies_app/core/widgets/default_elevatedbutton.dart';
import 'package:movies_app/core/widgets/defualt_text_form_filed.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import 'package:movies_app/features/cubit/user_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

class AvatarModel {
  final String title;
  final String imagePath;

  AvatarModel({required this.title, required this.imagePath});
}

// ignore: must_be_immutable
class RegisterScreen extends StatefulWidget {
  String? Title;
  Image? avatarImage;
  RegisterScreen({super.key, this.Title, this.avatarImage});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isArabic = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController PhoneController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  int currentAvatarIndex = 1;
  late final PageController avatarController = PageController(
    viewportFraction: 0.38,
    initialPage: currentAvatarIndex,
  );

  List<AvatarModel> get avatars => [
    AvatarModel(
      title: 'avatar_1'.tr(),
      imagePath: 'assets/images/Avatar_one.png',
    ),
    AvatarModel(
      title: 'avatar_2'.tr(),
      imagePath: 'assets/images/Avatar_two.png',
    ),
    AvatarModel(
      title: 'avatar_3'.tr(),
      imagePath: 'assets/images/Avatar_three.png',
    ),
    AvatarModel(
      title: 'avatar_4'.tr(),
      imagePath: 'assets/images/Avatar_four.png',
    ),
    AvatarModel(
      title: 'avatar_5'.tr(),
      imagePath: 'assets/images/Avatar_five.png',
    ),
    AvatarModel(
      title: 'avatar_6'.tr(),
      imagePath: 'assets/images/Avatar_six.png',
    ),
    AvatarModel(
      title: 'avatar_7'.tr(),
      imagePath: 'assets/images/Avatar_Seven.png',
    ),
    AvatarModel(
      title: 'avatar_8'.tr(),
      imagePath: 'assets/images/Avatar_eight.png',
    ),
    AvatarModel(
      title: 'avatar_9'.tr(),
      imagePath: 'assets/images/Avatar_nine.png',
    ),
    AvatarModel(
      title: 'avatar_10'.tr(),
      imagePath: 'assets/images/Avatar_ten.png',
    ),
  ];
  @override
  void dispose() {
    avatarController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.yellow),
          onPressed: () => Navigator.of(context).pushReplacementNamed('/login'),
        ),
        title: Text(
          'register'.tr(),
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: AppColors.yellow),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 180,
                  child: PageView.builder(
                    controller: avatarController,
                    itemCount: avatars.length,
                    onPageChanged: (index) {
                      setState(() {
                        currentAvatarIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final AvatarModel avatar = avatars[index];
                      final bool isSelectedAvatar = index == currentAvatarIndex;
                      final double avatarScale = isSelectedAvatar ? 1.0 : 0.8;
                      return Center(
                        child: AnimatedScale(
                          scale: avatarScale,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ClipOval(
                                child: Image.asset(
                                  avatars[index].imagePath,
                                  width:
                                      MediaQuery.of(context).size.width * 0.36,
                                  height:
                                      MediaQuery.of(context).size.width * 0.36,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 8.0),
                              Text(
                                avatars[index].title,

                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isSelectedAvatar
                                      ? FontWeight.bold
                                      : FontWeight.w400,
                                  color: isSelectedAvatar
                                      ? AppColors.yellow
                                      : Colors.transparent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 15),
                DefualtTextFormFiled(
                  controller: nameController,
                  hintText: 'name'.tr(),
                  prefixIcon: 'Name',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter_name'.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                DefualtTextFormFiled(
                  controller: emailController,
                  hintText: 'email'.tr(),
                  prefixIcon: 'email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter_email'.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                DefualtTextFormFiled(
                  controller: passwordController,
                  hintText: 'password'.tr(),
                  prefixIcon: 'password',
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter_password'.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                DefualtTextFormFiled(
                  controller: confirmPasswordController,
                  hintText: 'confirm_password'.tr(),
                  prefixIcon: 'password',
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter_confirm_password'.tr();
                    }
                    if (value != passwordController.text) {
                      return 'passwords_not_match'.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                DefualtTextFormFiled(
                  controller: PhoneController,
                  hintText: 'phone'.tr(),
                  prefixIcon: 'phone',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter_phone'.tr();
                    }
                    if (!RegExp(r'^\d{11}$').hasMatch(value)) {
                      return 'enter_valid_phone'.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                Defaultelevatedbutton(
                  title: 'create_account'.tr(),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      register();
                      setState(() {});
                    }
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'already_have_account'.tr(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: AppColors.textWhite,
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () =>
                          Navigator.of(context).pushReplacementNamed('/login'),
                      child: Text(
                        'login'.tr(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.yellow,
                        ),
                      ),
                    ),
                  ],
                ),
                Center(
                  child: AnimatedToggleSwitch<bool>.dual(
                    current: context.locale.languageCode == 'ar',
                    first: false,
                    second: true,
                    spacing: 0.0,
                    height: 50.0,
                    indicatorSize: const Size(55, 50),
                    style: const ToggleStyle(
                      borderColor: AppColors.yellow,
                      backgroundColor: Colors.transparent,
                      indicatorColor: AppColors.yellow,
                    ),
                    iconBuilder: (value) => ClipOval(
                      child: Image.asset(
                        value ? 'assets/images/EG.png' : 'assets/images/US.png',
                        width: 35,
                        height: 35,
                        fit: BoxFit.cover,
                      ),
                    ),
                    textBuilder: (value) => ClipOval(
                      child: Image.asset(
                        value ? 'assets/images/US.png' : 'assets/images/EG.png',
                        width: 35,
                        height: 35,
                        fit: BoxFit.cover,
                      ),
                    ),
                    onChanged: (isArabic) async {
                      if (isArabic) {
                        await context.setLocale(const Locale('ar'));
                      } else {
                        await context.setLocale(const Locale('en'));
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void register() {
    FirebaseServices.register(
          name: nameController.text,
          email: emailController.text,
          password: passwordController.text,
          phone: PhoneController.text,
          avatarId: currentAvatarIndex + 1,
        )
        .then((user) {
          Navigator.of(context).pushReplacementNamed('/home');
          context.read<UserCubit>().updateUser(user);

          Navigator.of(context).pushNamed('/home');
        })
        .catchError((error) {
          String? errorMessage;
          if (error is FirebaseAuthException) {
            errorMessage = error.message;
          }
          UiUtils.showErrorMessage(errorMessage);
        });
  }
}
