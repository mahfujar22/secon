import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class AdjustValueCard extends StatelessWidget {
  final Color backgroundColor;
  final String subTitle;
  final Widget icon;
  final VoidCallback onTap;

  const AdjustValueCard({
    super.key,
     required this.backgroundColor, 
    this.subTitle = '+10',
     required this.icon, 
     required this.onTap
     });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 81.h,
      width: 65.w,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding:  EdgeInsets.only(top: 10.w),
            child: SizedBox(
              height: 40.h,
              width: 70.w,
              child: icon,
            ),
          ),
          UIHelper.verticalSpace(3.h),
          Container(
            width: 33.w,
            height: 21.h,
             decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: Colors.transparent,
                border: Border.all(
                  color: Colors.transparent,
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
    );
  }
}