import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';


class CustomButtonTwo extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback onTap;
  final double height;
  final double width;
  final Color backgroundColor;
  final TextStyle? textStyle;

  const CustomButtonTwo({
    super.key,
    required this.title,
    required this.iconPath,
    required this.onTap,
    this.height = 52,
    this.width = double.infinity,
    this.backgroundColor = Colors.white,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.download,size: 20,color: AppColors.c3D3C36,),
            UIHelper.horizontalSpace(12.w),
            Text(
                title,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14,
                  color: AppColors.c3D3C36,
                ),
            ),
          ],
        ),
      ),
    );
  }
}
