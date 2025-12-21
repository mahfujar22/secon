import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/custom_button.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/ui_helpers.dart';

class DeleteDialogeWiget extends StatelessWidget {
  const DeleteDialogeWiget({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DeleteDialogeWiget();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16.w,
        right: 16.w,
        top: 20.h,
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Confirm Deletion',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.c000000,
              ),
            ),
            Text(
              'Are you sure you want to delete\n the subject [Subject Name] from\n [Class Name]?',
              textAlign: TextAlign.center,
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
              ),
            ),
            UIHelper.verticalSpace(24.h),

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
                  child: CustomButton(
                    onTap: () {},
                    name: "Confirm Delete",
                    bgColor: AppColors.cD4183D,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
