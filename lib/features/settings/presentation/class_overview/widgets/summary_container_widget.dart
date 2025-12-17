import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

class SummaryContainerWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final TextStyle? textStyle;
  final TextStyle? subtextStyle;
  final BorderRadius? borderRadius;
  final Color? bgColor;
  final Color? bgicon;
  final double? height;
  final double? width;
  final Widget icon;
  SummaryContainerWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.textStyle,
    this.borderRadius,
    this.bgColor,
    this.height,
    this.width,
    required this.icon,
    this.bgicon,
    this.subtextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 66,
      width: width ?? 150,
      decoration: BoxDecoration(
        color: bgColor ?? AppColors.cFFFFFF,
        borderRadius: borderRadius ?? BorderRadius.circular(12.sp),
        border: Border.all(color: AppColors.cDFE3E8),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: 32.w,
              height: 32.h,
              decoration: BoxDecoration(
                color: bgicon ?? AppColors.cF3E8FF,
                borderRadius: BorderRadius.circular(12.sp),
              ),
              child: icon,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textStyle ?? TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    color: AppColors.c9333EA,fontSize: 16,fontWeight: FontWeight.w600
                  )
                 
                ),
                Text(
                  subtitle,
                  style:
                      subtextStyle ?? TextFontStyle.textFontStyleFigtree14W400.copyWith(
                        color: AppColors.c595C53,fontSize: 12,
                      )
                      
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
