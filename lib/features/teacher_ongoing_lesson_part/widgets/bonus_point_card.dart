

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class BonusPointsCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final String points;
  final List<Color> gradientColors;
  final Widget icon;
  final VoidCallback? onTap;

  const BonusPointsCard({
    super.key,
    required this.title,
    required this.subTitle,
    required this.points,
    required this.gradientColors,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 20.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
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
                Text(
                  title,
                  style: TextFontStyle.textFontStyleFigtreeSamiBold24W600.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.cFFFFFF,
                  ),
                ),
                SizedBox(width: 8.w),
                SizedBox(
                  height: 20.h,
                  width: 20.w,
                  child: icon,
                ),
              ],
            ),
            SizedBox(height: 6.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  subTitle,
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.cFFFFFF.withOpacity(0.9),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Icon(Icons.circle, size: 4.sp, color: Colors.white70),
                ),
                Text(
                  points,
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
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