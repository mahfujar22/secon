import 'package:flutter/material.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_text_field_one.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/common_menu_dialoge.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/logout_dialoge_widget.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final TextEditingController _passwordTEController = TextEditingController();
  final TextEditingController _newpasswordTEController =
      TextEditingController();
  final TextEditingController _rePasswordTEController = TextEditingController();
  bool _obscureText = true;
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      appBar: AppBar(
        toolbarHeight: 60.h,
        elevation: 1,
        title: Text(
          "Change Password",
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            color: AppColors.c2E3227,
            fontSize: 18.sp,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(UIHelper.kDefaulutPadding()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // UIHelper.verticalSpace(32.w),
              Center(
                child: Text(
                  "Change Password",
                  style: TextFontStyle.textFontStyleFigtreeSamiBold24W600
                      .copyWith(color: AppColors.c3D3C36, fontSize: 24.sp),
                ),
              ),

              UIHelper.verticalSpace(4.w),

              Center(
                child: Text(
                  "Protect your account by updating your password. Enter your current password and set a new one to keep your account safe.",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(color: AppColors.c595C53),
                ),
              ),
              UIHelper.verticalSpaceSemiLarge,
              Text(
                "Current Password",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),

              UIHelper.verticalSpaceSmall,

              CommonTextField(
                controller: _newpasswordTEController,
                hintText: 'Enter your current password',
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
                "New password",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),

              UIHelper.verticalSpaceSmall,

              CommonTextField(
                controller: _passwordTEController,
                hintText: 'Enter your New password',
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
                "Confirm New Password",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextField(
                controller: _rePasswordTEController,
                hintText: 'Enter your confirm new password',
                suffixIcon: Icons.visibility,
                obscureText: obscureText,
                onSuffixTap: () {
                  setState(() {
                    obscureText = !obscureText;
                  });
                },
              ),

              UIHelper.verticalSpace(32.h),
              CustomButton(
                onTap: () {
                  CommonMenuDialog.show(
                    context,
                    text: "Password Changed \nSuccessfully",
                    onTap: () {
                      Future.delayed(Duration.zero, () {
                        LogoutDialogeWidget.show(context, onLogout: () {});
                      });
                    },
                  );
                },
                name: "Save Change",
                textStyle: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                    .copyWith(color: AppColors.cFFFFFF),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
