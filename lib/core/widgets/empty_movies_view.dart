import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EmptyMoviesView extends StatelessWidget {
  const EmptyMoviesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SvgPicture.asset(
        'assets/images/empty_popcorn.svg',
        width: 168.w,
        height: 140.h,
        fit: BoxFit.contain,
      ),
    );
  }
}
