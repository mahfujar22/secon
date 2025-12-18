import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class DeductButton extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback onTap;
  final double? height;
  final double? borderRadius;

  const DeductButton({
    super.key,
    required this.title,
    required this.onTap,
    this.color = AppColors.cD4183D,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 48.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius ?? 14.r),
          border: Border.all(color: color, width: 1),
        ),
        child: Text(
          title,
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            color: color,
            fontSize: 16.sp,
          ),
        ),
      ),
    );
  }
}