
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/common_arow_back_widgets.dart';
import 'package:yanivash/common/custom_button_tow.dart';
import 'package:yanivash/common/custom_text_field_one.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final TextEditingController _passwordTEController = TextEditingController();
  final TextEditingController _rePasswordTEController = TextEditingController();
  bool _obscureText = true;
  bool obscureText = true;

  void showPasswordUpdatedDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Container(
            width: 320.w,
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.cFFFFFF,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72.w,
                  height: 72.w,
                  decoration: BoxDecoration(
                    color: AppColors.allPrimaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: AppColors.allPrimaryColor,
                    size: 40.sp,
                  ),
                ),
                UIHelper.verticalSpace(12.h),
                Text(
                  "Password Updated!",
                  style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                    fontSize: 24.sp,
                    color: AppColors.c3D3C36,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                Text(
                  "Your password has been changed.\nYou're all set to log in now.",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400,
                ),
                UIHelper.verticalSpace(30.h),
                CustomButtonTow(
                  name: 'Login now',
                  onCallBack: () {
                    NavigationService.goBack;
                  },
                  context: context,
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(UIHelper.kDefaulutPadding()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(55.w),

              Center(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonArrowBackWidgets(
                      onTap: () => NavigationService.goBackCall(),
                    ),
                    UIHelper.horizontalSpaceSmall,
                    Container(
                      width: 232.w,
                      height: 125.h,
                      decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(12)),
                      child: Placeholder(),
                    ),
                  ],
                ),
              ),

              UIHelper.verticalSpaceSmall,

              Center(
                child: Text(
                  "New Password",
                  style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                    fontSize: 24.sp,
                    color: AppColors.c3D3C36,
                  ),
                ),
              ),
              UIHelper.verticalSpace(4.h),
              Center(
                child: Text(
                  "create a new password to continue your journey with kickback",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400,
                ),
              ),

              UIHelper.verticalSpaceSemiLarge,

              Text(
                "New password",
                style: TextFontStyle.textFontStyleManropeMedium14W500.copyWith(
                  color: AppColors.c1F2120,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextField(
                controller: _passwordTEController,
                hintText: 'Enter your password',
                suffixIcon: Icons.visibility,
                obscureText: _obscureText,
                onSuffixTap: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              ),

              UIHelper.verticalSpaceMedium,

              Text(
                "Confirm password",
                style: TextFontStyle.textFontStyleManropeMedium14W500.copyWith(
                  color: AppColors.c1F2120,
                ),
              ),

              UIHelper.verticalSpaceSmall,

              CommonTextField(
                controller: _rePasswordTEController,
                hintText: 'Enter your password',
                suffixIcon: Icons.visibility,
                obscureText: obscureText,
                onSuffixTap: () {
                  setState(() {
                    obscureText = !obscureText;
                  });
                },
              ),

              UIHelper.verticalSpace(32.h),
              CustomButtonTow(
                name: 'Continue',
                onCallBack: () {
                  showPasswordUpdatedDialog();
                },
                context: context,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
