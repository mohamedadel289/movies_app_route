import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/UiUtils.dart';
import 'package:movies_app/core/widgets/default_elevatedbutton.dart';
import 'package:movies_app/core/widgets/defualt_text_form_filed.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import 'package:movies_app/features/cubit/local_language.dart';
import 'package:movies_app/features/cubit/user_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
    final appCubit = context.watch<Appcubit>();
  final bool isArabic = appCubit.state.languageCode == 'ar';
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
                    hintText: 'Email',
                    prefixIcon: 'email',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 22.5),
                  DefualtTextFormFiled(
                    controller: passwordController,
                    hintText: 'Password',
                    prefixIcon: 'password',
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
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
                        'Forgot Password ?',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppColors.yellow,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Defaultelevatedbutton(
                    title: 'Login',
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
                        'Don\'t Have account?',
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
                          'Create One',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.yellow,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Divider(color: AppColors.yellow, thickness: 1),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(
                            'OR',
                            style: TextStyle(
                              color: AppColors.yellow,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Expanded(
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
                    label: const Text(
                      'Login with Google',
                      style: TextStyle(
                        color: AppColors.borderGrey,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: AnimatedToggleSwitch<bool>.dual(
                      current: isArabic,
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

                      onChanged: (index) {
                        appCubit.changeLanguage(index);
                        setState(() {});
                        // Handle toggle switch change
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

