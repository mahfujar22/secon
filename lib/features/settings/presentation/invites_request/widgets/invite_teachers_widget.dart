import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../common/custom_button.dart';
import '../../../../../common/custom_text_field.dart';
import '../../../../../constants/text_font_style.dart';
import '../../../../../gen/colors.gen.dart';
import '../../../../../helpers/ui_helpers.dart';

class InviteTeachersWidget extends StatelessWidget {
  InviteTeachersWidget({super.key});
  final TextEditingController _text = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Invite Teachers',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.c000000,
              ),
            ),
            Text(
              'Send an invitation to a teacher to join your class',
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
              ),
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              "Teacher Email",
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                color: AppColors.c2E3227,
              ),
            ),
            UIHelper.verticalSpace(8.h),

            CommonTextFromField(
              controller: _text,
              borderColor: AppColors.cF0F0F0,
              height: 48.h,
              hintText: "Enter email address",
              hintStyle: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c919191,
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              "Secret Code",
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                color: AppColors.c2E3227,
              ),
            ),
            UIHelper.verticalSpace(8.h),

            CommonTextFromField(
              controller: _text,
              borderColor: AppColors.cF0F0F0,
              height: 48.h,
              hintText: "Enter your class secret code",
              hintStyle: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c919191,
              ),
            ),

            UIHelper.verticalSpace(16.h),
            Text(
              "Select Subject",
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                color: AppColors.c2E3227,
              ),
            ),
            UIHelper.verticalSpace(8.h),

            Container(
              height: 52.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColors.cFFFFFF,
                borderRadius: BorderRadius.circular(12.sp),
                border: Border.all(color: AppColors.cDFE3E8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Choose subject",
                    style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                      color: AppColors.c595C53,
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ),

            UIHelper.verticalSpace(20.h),
            CustomButton(
              onTap: () {},
              name: "Send Invitation",
              icon: Icon(Icons.send, color: AppColors.cFFFFFF, size: 20.sp),
              textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500
                  .copyWith(color: AppColors.cFFFFFF),
            ),
          ],
        ),
      ),
    );
  }
}
