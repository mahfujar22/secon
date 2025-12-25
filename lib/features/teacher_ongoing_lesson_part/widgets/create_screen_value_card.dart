import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart' show AppColors;
import '../../../helpers/ui_helpers.dart';

class CreateScreenValueCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final Color backgroundColor;
  final Widget icon;
  final VoidCallback onTap;

  const CreateScreenValueCard({
    super.key,
    required this.title,
    required this.subTitle,
    required this.backgroundColor,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColors.cEBEBEB,
            width: 2,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                alignment: Alignment.center,
                height: 40, 
                width: 40,
                decoration: const BoxDecoration(
                  color: AppColors.cF3F4F6,
                  shape: BoxShape.circle,
                ),
                child: SizedBox(
                  height: 28.h,  
                  width: 28.w,
                  child: icon,
                ),
              ),
              UIHelper.verticalSpace(6.h), 
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.c1A1A1A,
                ),
              ),
              UIHelper.verticalSpace(4.h), 
              Text(
                subTitle,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.c6A7282,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}