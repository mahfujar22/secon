import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';

import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final String subtext;

  const TextWidget({super.key, required this.text, required this.subtext});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            fontSize: 16.sp,
            color: AppColors.c25221F,
          ),
          textAlign: TextAlign.left,
        ),
        UIHelper.verticalSpace(8.h),
        Text(
          subtext,
          style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
            color: AppColors.cA5ACA9,
          ),
          textAlign: TextAlign.left,
        ),
      ],
    );
  }
}
