import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../constants/text_font_style.dart';
import '../../../../../gen/colors.gen.dart';

class CommonTextContainer extends StatelessWidget {
  final String name;
  final Color? bgColor;
  final TextStyle? textStyle;
  final double? width;
  final double? height;
  final double? border;
  final Color? borderColor;
  final VoidCallback? onTap;


  CommonTextContainer({
    super.key,
    required this.name,
    this.bgColor,
    this.textStyle,
    this.height,
    this.border,
    this.width,
    this.borderColor,
     this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, 
      child: Container(
        width: width ?? 86.w,
        height: height ?? 26.h,
        decoration: BoxDecoration(
          color: bgColor ?? AppColors.cF4F6F8,
          
          borderRadius: BorderRadius.circular(12.r),
           border: border == null
        ? null
        : Border.all(
            color: borderColor ?? AppColors.cFFFFFF, 
            width: border!,
          ),
        ),
        child: FittedBox(
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child: Text(
              name,
              style:
                  textStyle ??
                  TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.cFFFFFF,
                    decoration: TextDecoration.none,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
