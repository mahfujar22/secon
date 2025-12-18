import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class CustomIconButton extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final IconData icon;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final Color iconColor;
  final double borderRadius;
  final double iconSize;
  final EdgeInsetsGeometry padding;

  const CustomIconButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.icon,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.iconColor,
    this.borderRadius = 12,
    this.iconSize = 20,
    this.padding = const EdgeInsets.symmetric(vertical: 16),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 148.w,
        height: 48.h,
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius.r),
          border: Border.all(
            color: borderColor,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: iconColor,
              size: iconSize.sp,
            ),
            UIHelper.verticalSpace(8.w),
            Text(
              title,
             style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
             color: textColor,
             ),
            ),
          ],
        ),
      ),
    );
  }
}
