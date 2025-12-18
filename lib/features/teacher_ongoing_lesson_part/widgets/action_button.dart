import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class CustomActionButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;

  const CustomActionButton({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 85.w,
        height: 31.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: AppColors.cFFFFFF,
          border: Border.all(
            color: AppColors.cF4F6F8,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(
              icon,
              color: iconColor ?? AppColors.c595C53,
              size: 16.sp,
            ),
            Text(
              title,
              style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                fontSize: 14.sp,
                color: textColor ?? AppColors.c595C53,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
