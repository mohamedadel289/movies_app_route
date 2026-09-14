import 'package:flutter/material.dart';
import 'package:movies_app/core/theme/app_theme.dart';

class Defaultelevatedbutton extends StatelessWidget {
  final String title;
  void Function()? onPressed;
  
  

  Defaultelevatedbutton({required this.title, this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        fixedSize: const Size(392, 56),
        backgroundColor: Colors.yellow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.bodyLarge?.copyWith(color: AppColors.borderGrey),
      ),
    );
  }
}
