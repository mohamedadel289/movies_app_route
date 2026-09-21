import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/UiUtils.dart';
import 'package:movies_app/core/widgets/default_elevatedbutton.dart';
import 'package:movies_app/core/widgets/defualt_text_form_filed.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import 'package:movies_app/features/cubit/user_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isArabic = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SafeArea(
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    'assets/images/login_logoo.png',
                    height: MediaQuery.of(context).size.height * 0.23,
                  ),
                  const SizedBox(height: 40),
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
                  const SizedBox(height: 22.5),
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
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/forget_password');
                      },
                      child: Text(
                        'forgot_password'.tr(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppColors.yellow,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Defaultelevatedbutton(
                    title: 'login'.tr(),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        login();
                        setState(() {});
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'dont_have_account'.tr(),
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
                        onPressed: () => Navigator.of(
                          context,
                        ).pushReplacementNamed('/register'),
                        child: Text(
                          'create_one'.tr(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.yellow,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Expanded(
                          child: Divider(color: AppColors.yellow, thickness: 1),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(
                            'or'.tr(),
                            style: const TextStyle(
                              color: AppColors.yellow,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        const Expanded(
                          child: Divider(color: AppColors.yellow, thickness: 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(392, 56),
                      backgroundColor: Colors.yellow,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      'assets/icons/🦆 icon _google_.svg',
                      width: 24,
                      height: 24,
                    ),
                    label: Text(
                      'login_with_google'.tr(),
                      style: const TextStyle(
                        color: AppColors.borderGrey,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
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
                          value
                              ? 'assets/images/EG.png'
                              : 'assets/images/US.png',
                          width: 35,
                          height: 35,
                          fit: BoxFit.cover,
                        ),
                      ),
                      textBuilder: (value) => ClipOval(
                        child: Image.asset(
                          value
                              ? 'assets/images/US.png'
                              : 'assets/images/EG.png',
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
      ),
    );
  }

  void login() {
    if (!formKey.currentState!.validate()) return;
    _login();
  }

  Future<void> _login() async {
    try {
      final user = await FirebaseServices.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      if (!mounted) return;
      context.read<UserCubit>().updateUser(user);
      Navigator.of(context).pushReplacementNamed('/home');
    } on FirebaseAuthException catch (error) {
      final message = switch (error.code) {
        'invalid-credential' ||
        'user-not-found' ||
        'wrong-password' => 'Email or password is incorrect.',
        'invalid-email' => 'Please enter a valid email address.',
        'user-disabled' => 'This account has been disabled.',
        _ => error.message ?? 'Firebase authentication failed: ${error.code}',
      };
      UiUtils.showErrorMessage(message);
    } on FirebaseException catch (error) {
      final message = switch (error.code) {
        'permission-denied' =>
          'Login succeeded, but Firestore permissions blocked your profile.',
        'unavailable' => 'Firebase is temporarily unavailable.',
        _ => error.message ?? 'Firebase error: ${error.code}',
      };
      UiUtils.showErrorMessage(message);
    } catch (error) {
      UiUtils.showErrorMessage('Login error: $error');
    }
  }
}
