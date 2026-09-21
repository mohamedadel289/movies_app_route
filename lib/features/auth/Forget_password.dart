import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/UiUtils.dart';
import 'package:movies_app/core/widgets/default_elevatedbutton.dart';
import 'package:movies_app/core/widgets/defualt_text_form_filed.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';
import 'package:easy_localization/easy_localization.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.yellow),
          onPressed: () => Navigator.of(context).pushReplacementNamed('/login'),
        ),
        title: Text(
          'forget_password_title'.tr(),
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: AppColors.yellow),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset(
                  'assets/images/Forgot_password.png',
                  height: MediaQuery.of(context).size.height * 0.4,
                  width: double.infinity,
                ),
                const SizedBox(height: 24),
                DefualtTextFormFiled(
                  controller: emailController,
                  hintText: 'enter_your_email'.tr(),
                  prefixIcon: 'email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'enter_email'.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Defaultelevatedbutton(
                  title: 'verify_email'.tr(),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      verifyEmail();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void verifyEmail() {
    if (formKey.currentState!.validate()) {
      FirebaseServices.forgetPassword(email: emailController.text)
          .then((_) {
            Navigator.of(context).pushNamed('/login');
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
}
