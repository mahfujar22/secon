import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_outline_button.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/toast.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class CardTow extends StatelessWidget {
  const CardTow({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cFFFFFF,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              width: 64.w,
              height: 54.h,
              decoration: BoxDecoration(
                color: AppColors.cE6E6E6.withValues(alpha: .8),
                borderRadius: BorderRadius.circular(100.sp),
              ),
              child: Icon(Icons.add, size: 30.sp),
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              'Create New Class',
              style: TextFontStyle.font16c3D3C36figtreeInterw500,
            ),
            UIHelper.verticalSpace(8.h),
            Text(
              'Add a new class to start managing more \nstudents and lessons',
              style: TextFontStyle.font14c595C53figtreeInterw400,
              textAlign: TextAlign.center,
            ),
            UIHelper.verticalSpace(24.h),
            CustomOutlineButton(
              onTap: ToastUtil.showSuccessMessage.toString,
              btnName: "Create New Class",
            ),
          ],
        ),
      ),
    );
  }
}
