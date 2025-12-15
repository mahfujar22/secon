import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class ContainerWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String titleName;
  final String number;
  final TextStyle? textStyle;
  final double? borderRadius;
  final Color? bgColor;
  final Color? fontColor;
  final Color? fontNumColor;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? fontNumSize;
  final IconData icon;
  final double? iconSize;
  final Color? iconContainerColor;
  final Color? iconColor;
  ContainerWidget({
    super.key,
    this.height,
    this.width,
    required this.onTap,
    required this.titleName,
    this.textStyle,
    this.borderRadius,
    this.bgColor,
    this.fontColor,
    this.fontSize,
    required this.icon,
    required this.number,
    this.fontNumColor,
    this.fontNumSize,
    this.iconContainerColor,
    this.iconSize,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 48.h,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        decoration: ShapeDecoration(
          color: bgColor ?? AppColors.allPrimaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
            side: BorderSide(color: bgColor ?? AppColors.allPrimaryColor),
          ),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: BoxDecoration(
                    color: iconContainerColor,
                    borderRadius: BorderRadius.circular(12.sp),
                  ),
                  child: Icon(icon, size: iconSize, color: iconColor),
                ),
              ),
              UIHelper.horizontalSpaceSmall,
              Expanded(
                flex: 5,
                child: Text(
                  titleName,
                  style:
                      textStyle ??
                      TextFontStyle.font14c595C53figtreeInterw400.copyWith(
                        color: fontColor ?? Color(0xFFF6F4EC),
                        fontWeight: FontWeight.w700,
                        fontSize: fontSize ?? 14.sp,
                      ),
                ),
              ),

              Expanded(
                flex: 1,
                child: Text(
                  number,
                  style:
                      textStyle ??
                      TextFontStyle.font14c595C53figtreeInterw400.copyWith(
                        color: fontNumColor ?? Color(0xFFF6F4EC),
                        fontWeight: FontWeight.w600,
                        fontSize: fontNumSize ?? 16.sp,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
