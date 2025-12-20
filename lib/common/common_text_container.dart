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

  CommonTextContainer({
    super.key,
    required this.name,
    this.bgColor,
    this.textStyle, this.height, this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width:width?? 86.w,
      height:height?? 26.h,
      decoration: BoxDecoration(
        color: bgColor ?? AppColors.cF4F6F8,
        borderRadius: BorderRadius.circular(12),
      ),
      child: FittedBox(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            name,
            style: textStyle ?? TextFontStyle.textFontStyleFigtree14W400.copyWith(
              color: AppColors.cFFFFFF,
            ),
          ),
        ),
      ),
    );
  }
}


