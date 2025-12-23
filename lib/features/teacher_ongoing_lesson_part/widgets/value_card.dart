import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart' show AppColors;
import '../../../helpers/ui_helpers.dart';

class CommonValueCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final Color backgroundColor;
  final Widget icon;
  final VoidCallback onTap;

  const CommonValueCard({
    super.key,
    required this.title,
    this.subTitle = 'Tap to add+10',
    required this.backgroundColor,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 32.h,
              width: 32.w,
              child: icon,
            ),
            UIHelper.verticalSpace(8.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextFontStyle.textFontStyleFigtreeSamiBold24W600.copyWith(
                fontSize: 16.sp,
                color: AppColors.cFFFFFF,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Container(
              width: 83.w,
              height: 21.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: Colors.transparent,
                border: Border.all(
                  color: AppColors.cF4F6F8,
                  width: 0.5,
                ),
              ),
              child: Text(
                textAlign: TextAlign.center,
                subTitle,
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 10.sp,
                  color: AppColors.cFFFFFF,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}