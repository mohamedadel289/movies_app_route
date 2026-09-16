// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movies_app/core/theme/app_theme.dart';

class DefualtTextFormFiled extends StatefulWidget {
  String hintText;
  TextEditingController? controller;
  String? suffixIcon;
  bool isPassword;
  String? Function(String?)? validator;
  String? prefixIcon;
  void Function(String)? onChanged;
  int maxLines;

  DefualtTextFormFiled({
    super.key,
    required this.hintText,
    this.controller,
    this.suffixIcon,
    this.isPassword = false,
    this.validator,
    required this.prefixIcon,
    this.onChanged,
    this.maxLines = 1,
  });

  @override
  State<DefualtTextFormFiled> createState() => _DefualtTextFormFiledState();
}

class _DefualtTextFormFiledState extends State<DefualtTextFormFiled> {
  late bool obscureText = widget.isPassword;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: obscureText,
      validator: widget.validator,
      onChanged: widget.onChanged,
      maxLines: widget.maxLines,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      style: const TextStyle(
        fontSize: 16.0,
        color: AppColors.white,
      ),
      decoration: InputDecoration(
        hintText: widget.hintText,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 20.0,
          horizontal: 18.0,
        ),
        prefixIcon: widget.prefixIcon == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  top: 12.0,
                  bottom: 12.0,
                ),
                child: SvgPicture.asset(
                  'assets/icons/${widget.prefixIcon}.svg',
                  width: 24,
                  height: 24,
                ),
              ),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    obscureText = !obscureText;
                  });
                },
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                ),
              )
            : widget.suffixIcon == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  top: 12.0,
                  bottom: 12.0,
                ),
                child: SvgPicture.asset(
                  'assets/icons/${widget.suffixIcon}.svg',
                  width: 24,
                  height: 24,
                ),
              ),
      ),
    );
  }
}
