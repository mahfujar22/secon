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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textStyle ?? TextFontStyle.font16c9333EAfigtreeInterw600,
              ),
              Text(
                subtitle,
                style:
                    subtextStyle ?? TextFontStyle.font12c595C53figtreeInterw400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
