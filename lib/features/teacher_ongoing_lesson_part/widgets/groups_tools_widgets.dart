import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class GroupToolsWidgets extends StatelessWidget {
  final String title;
  final List<Color> gradientColors;
  final Widget icon;
  final TextStyle? textStyle;
  final VoidCallback? onTap;
  final double? border;
  final Color? borderColor;

  const GroupToolsWidgets({
    super.key,
    required this.title,
    this.textStyle,
    required this.gradientColors,
    required this.icon,
    this.onTap,
    this.border,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 44.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: border == null
              ? null
              : Border.all(
                  color: borderColor ?? AppColors.cFFFFFF,
                  width: border!,
                ),
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20.h, width: 20.w, child: icon),
                SizedBox(width: 8.w),
                Text(
                  title,
                  style:
                      textStyle ??
                      TextFontStyle.textFontStyleFigtreeBold24W600.copyWith(
                        fontSize: 14.sp,
                        color: AppColors.cFFFFFF,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
