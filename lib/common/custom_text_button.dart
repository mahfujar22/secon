import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

class CustomTextButton extends StatelessWidget {
  final VoidCallback onTap;
  final String btnName;
  final TextStyle? textStyle;
  final Color? fontColor;
  final double? fontSize;

  const CustomTextButton({
    super.key,
    required this.onTap,
    required this.btnName,
    this.textStyle,
    this.fontSize,
    this.fontColor,
  });

  @override
  Widget build(BuildContext context) {

    return  GestureDetector(
      onTap: onTap,
      child: Text(
          btnName,
          style:
              textStyle ??
              TextFontStyle.font14c000000figtreeInterw400.copyWith(
                color: fontColor ?? AppColors.cFFFFFF,
                color: fontColor ?? AppColors.cwhiteFFFFFF,

                color: fontColor ?? AppColors.cFFFFFF,

                fontWeight: FontWeight.w500,
                fontSize: fontSize ?? 16.sp,
              ),
        ),
    );
  }
}
