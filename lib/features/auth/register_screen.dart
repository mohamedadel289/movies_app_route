import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/default_elevatedbutton.dart';
import 'package:movies_app/core/widgets/defualt_text_form_filed.dart';
class AvatarModel {
  final String title;
  final String imagePath;

  AvatarModel({required this.title, required this.imagePath});
}
class RegisterScreen extends StatefulWidget {
  String? Title;
  Image? avatarImage;
   RegisterScreen({super.key, this.Title,this.avatarImage});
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

  final List<AvatarModel> avatars = [
    AvatarModel(title: 'Avatar One', imagePath: 'assets/images/Avatar_one.png'),
    AvatarModel(title: 'Avatar Two', imagePath: 'assets/images/Avatar_two.png'),
    AvatarModel(title: 'Avatar Three', imagePath: 'assets/images/Avatar_three.png'),
    AvatarModel(title: 'Avatar Four', imagePath: 'assets/images/Avatar_four.png'),
    AvatarModel(title: 'Avatar Five', imagePath: 'assets/images/Avatar_five.png'),
    AvatarModel(title: 'Avatar Six', imagePath: 'assets/images/Avatar_six.png'),
    AvatarModel(title: 'Avatar Seven', imagePath: 'assets/images/Avatar_Seven.png'),
    AvatarModel(title: 'Avatar Eight', imagePath: 'assets/images/Avatar_eight.png'),
    AvatarModel(title: 'Avatar Nine', imagePath: 'assets/images/Avatar_nine.png'),
    AvatarModel(title: 'Avatar Ten', imagePath: 'assets/images/Avatar_ten.png'),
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
          'Register',
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: AppColors.yellow),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                                width: MediaQuery.of(context).size.width * 0.36,
                                height: MediaQuery.of(context).size.width * 0.36,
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
                hintText: 'Name',
                prefixIcon: 'Name' ,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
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
               const SizedBox(height: 15),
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
               const SizedBox(height: 15),
              DefualtTextFormFiled(
                controller: confirmPasswordController,
                hintText: 'Confirm Password',
                prefixIcon: 'password',
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm your password';
                  }
                  if (value != passwordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
               const SizedBox(height: 15),
              DefualtTextFormFiled(
                controller: PhoneController,
                hintText: 'Phone',
                prefixIcon: 'phone',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
                Defaultelevatedbutton(
                    title: 'Create Account',
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                       
                      }
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don\'t Have Account?',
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
                        onPressed: ()=> Navigator.of(context).pushReplacementNamed('/login'),
                        child: Text(
                          'Login',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.yellow,
                          ),
                        ),
                      ),
                    ],
                  ),
<<<<<<< Updated upstream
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
=======
                ),
                const SizedBox(height: 15),
                DefualtTextFormFiled(
                  controller: nameController,
                  hintText: 'Name',
                  prefixIcon: 'Name',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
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
                const SizedBox(height: 15),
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
                const SizedBox(height: 15),
                DefualtTextFormFiled(
                  controller: confirmPasswordController,
                  hintText: 'Confirm Password',
                  prefixIcon: 'password',
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                DefualtTextFormFiled(
                  controller: PhoneController,
                  hintText: 'Phone',
                  prefixIcon: 'phone',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your phone number';
                    }
                    if (!RegExp(r'^\d{11}$').hasMatch(value)) {
                      return 'Please enter a valid 11-digit phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                Defaultelevatedbutton(
                  title: 'Create Account',
                  onPressed: () {
                    // Navigate to the login screen
                    Navigator.of(context).pushReplacementNamed('/home');
                    if (formKey.currentState!.validate()) {
                      register(
                      );
                      setState(() {});
                    }
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t Have Account?',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: AppColors.textWhite,
>>>>>>> Stashed changes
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
                        isArabic = index;
                        setState(() {});
                        // Handle toggle switch change
                      },
                    ),
                  ),
              
            ],
          ),
        ),
      ),
    );
  }
}
