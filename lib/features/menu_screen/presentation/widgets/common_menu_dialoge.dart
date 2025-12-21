import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class CommonMenuDialog extends StatelessWidget {
  final VoidCallback onTap;
  final String text;

  const CommonMenuDialog({super.key, required this.onTap, required this.text});

  static void show(
    BuildContext context, {
    required String text,
    required VoidCallback onTap,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return CommonMenuDialog(text: text, onTap: onTap);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.cFFFFFF,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: SizedBox(
        width: 320.w,
        height: 338.h,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Positioned(
                    child: Container(
                      width: 120.w,
                      height: 120.h,
                      decoration: BoxDecoration(
                        color: AppColors.cFFEDD5,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24.w,
                    top: 24.h,
                    child: Container(
                      width: 72.w,
                      height: 72.h,
                      decoration: BoxDecoration(
                        color: AppColors.allPrimaryColor,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: Icon(
                        Icons.check,
                        size: 34.sp,
                        color: AppColors.cFFFFFF,
                      ),
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(16.h),
              Text(
                text,
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                    .copyWith(fontSize: 20.sp, color: AppColors.c212B36),
              ),
              SizedBox(height: 24.h),
              CustomButton(onTap: onTap, name: "Go Back"),
            ],
          ),
        ),
      ),
    );
  }
}
