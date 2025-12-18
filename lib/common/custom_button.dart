import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String name;
  final TextStyle? textStyle;
  final double? borderRadius;
  final Color? bgColor;
  final Color? borderColor;
  final Color? fontColor;
  final double? height;
  final double? width;
  final double? fontSize;
  final Widget? icon;

  const CustomButton({
    super.key,
    required this.onTap,
    required this.name,
    this.textStyle,
    this.borderRadius,
    this.bgColor,
    this.height,
    this.width,
    this.fontSize,
    this.fontColor,
    this.icon, this.borderColor, 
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
            side: BorderSide(color: borderColor ?? AppColors.allPrimaryColor),
          ),
        ),
        child: FittedBox(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[icon!, SizedBox(width: 8.w)],

              Text(
                name,
                style:
                    textStyle ??
                    TextFontStyle.textFontStyleFigtree14W400.copyWith(
                      color: fontColor ?? Color(0xFFF6F4EC),
                      fontWeight: FontWeight.w700,
                      fontSize: fontSize ?? 14.sp,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
