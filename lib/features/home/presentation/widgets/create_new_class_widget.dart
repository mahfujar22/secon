import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_outline_button.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/toast.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class CreateNewClassWidget extends StatelessWidget {
  const CreateNewClassWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      color: AppColors.cFFFFFF,
      child: Padding(
        padding:  EdgeInsets.all(20.w),
        child: Column(
          children: [
            Container(
              width: 64.w,
              height: 54.h,
              decoration: BoxDecoration(
                color: AppColors.cF4F6F8.withValues(alpha: .8),
                borderRadius: BorderRadius.circular(100.r),
                
              ),
              child: Icon(Icons.add, size: 30.sp),
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              'Create New Class',
              style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                color: AppColors.c1F2120,
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Text(
              'Add a new class to start managing more \nstudents and lessons',
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
              ),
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
