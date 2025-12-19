import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/custom_button.dart';
import '../../../../../common/custom_text_field.dart';
import '../../../../../constants/text_font_style.dart';
import '../../../../../gen/colors.gen.dart';
import '../../../../../helpers/ui_helpers.dart';

class BottomDialoge extends StatelessWidget {
  BottomDialoge({super.key});
  final TextEditingController _text = TextEditingController();
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return BottomDialoge();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 20,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'All Subject Teachers',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.c000000,
              ),
            ),
            Text(
              'View and manage teachers attached \nto this class',
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
              ),
            ),
            UIHelper.verticalSpace(20.h),
            Text(
              "Class Setting",
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                color: AppColors.c2E3227,
              ),
            ),
            UIHelper.verticalSpace(8.h),

            CommonTextFromField(
              controller: _text,
              hintText: "Enter subject name",
              hintStyle: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c919191
              ),
            ),

            UIHelper.verticalSpace(16.h),
            Text(
              "Assign a Teacher",
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                color: AppColors.c2E3227,
              ),
            ),
            UIHelper.verticalSpace(8.h),

            Container(
              height: 52.h,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.cFFFFFF,
                borderRadius: BorderRadius.circular(12.sp),
                border: Border.all(color: AppColors.cDFE3E8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Choose a teacher",
                    style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                      color: AppColors.c595C53,
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ),

            UIHelper.verticalSpace(32.h),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onTap: () => Navigator.pop(context),
                    name: "Cancel",
                    bgColor: AppColors.cFFFFFF,
                    fontColor: AppColors.c3D3C36,
                    borderColor: AppColors.cDFE3E8,
                  ),
                ),
                UIHelper.horizontalSpace(16.w),
                Expanded(
                  child: CustomButton(onTap: () {}, name: "Add Subject"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
