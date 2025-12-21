import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';

class LogoutDialogeWidget extends StatelessWidget {
  const LogoutDialogeWidget({super.key});

  static void show(BuildContext context, {required VoidCallback onLogout}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return LogoutDialogeWidget();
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
        height: 245.h,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 44.w, height: 50.h, child: Placeholder()),
              UIHelper.verticalSpace(16.h),
              Text(
                "Log Out?",
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                    .copyWith(fontSize: 20.sp, color: AppColors.c212B36),
              ),
              Text(
                "Are you sure you want to log out.",
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                  color: AppColors.cA5ACA9,
                ),
              ),
              UIHelper.verticalSpace(24.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        NavigationService.navigateAndClearStack(
                          Routes.homeScreen,
                        );
                      },
                      name: "Cancel",
                      bgColor: AppColors.cF3F4F6,
                      borderColor: AppColors.cF3F4F6,
                      textStyle: TextFontStyle.textFontStyleManropeMedium14W500
                          .copyWith(color: AppColors.c3D3C36, fontSize: 16.sp),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        NavigationService.navigateAndClearStack(
                          Routes.logInScreen,
                        );
                      },
                      name: "Log Out",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
