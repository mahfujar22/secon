import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/common/custom_text_field_one.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/auth/widgets/common_widgets.dart';
import 'package:yanivash/gen/assets.gen.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';


class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  bool _obscureText = true;
  bool isChecked = false;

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
              UIHelper.verticalSpace(55.h),
              Center(
                child: Container(
                  width: 232.w,
                  height: 125.h,
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(12)),
                  child: Placeholder(),
                ),
              ),
              UIHelper.verticalSpaceSmall,
              Center(
                child: Text(
                  "Welcome to Derech Erets",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleManropeSemiBold20W600,
                ),
              ),
              UIHelper.verticalSpace(4.h),
              Center(
                child: Text(
                  "Empowering Teachers to Lead with Values",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                    fontSize: 14.sp,
                  ),
                ),
              ),
              UIHelper.verticalSpaceSemiLarge,
              Text(
                "Email Address",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c1F2120,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextField(
                controller: _emailTEController,
                hintText: 'Enter Your Email',
              ),
              UIHelper.verticalSpaceMedium,
              Text(
                "password",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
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
              UIHelper.verticalSpaceSmall,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (value) {
                      setState(() {
                        isChecked = value!;
                      });
                    },
                  ),
                  Text(
                    "Remember me",
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                      fontSize: 14.sp,
                      color: AppColors.c3D3C36
                    ),
                  ),
                  UIHelper.horizontalSpace(70.h),
                  GestureDetector(
                    onTap: () {
                       NavigationService.navigateTo(Routes.forgetPassScreen );
                    },
                    child: Text(
                      "Forgot password?",
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.allPrimaryColor,
                          decoration: TextDecoration.underline,
                        ),
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(32.h),
              CustomButtonTow(
                name: 'Log In',
                onCallBack: () {
                  // NavigationService.navigateTo(Routes.forgetPassScreen);
                  // log("Sign in Called");
                },
                context: context,
              ),
              UIHelper.verticalSpaceSemiLarge,
              Center(
                /*child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Divider(
                      indent: 5,
                      thickness: 3,
                      color: AppColor.primaryColors,
                    ),
                    Text(
                      'or Continue with',
                      style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                        color: AppColor.c3D3C36
                      ),
                    ),
                    Divider(
                      indent: 5,
                      thickness: 3,
                      color: Colors.black,
                    ),
                  ],
                ),*/
               child:  Row(
                  children: <Widget>[
                    Expanded(
                      child: Divider(
                        indent: 60, color: AppColors.c868686, thickness: 1),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.0),
                      child: Text(
                        'Or sign in with',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.c868686,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        endIndent: 60,
                        color: AppColors.c868686, thickness: 1,),
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpace(24.w),
              CommonIconButton(
                title: "Continue with Google",
                iconPath: Assets.images.googleLogo.path,
                backgroundColor: AppColors.cF0F0F0,
                onTap: () {
                },
              ),
              UIHelper.verticalSpaceMedium,
              CommonIconButton(
                title: "Continue with Apple",
                iconPath: Assets.images.appleLogosu.path,
                backgroundColor: AppColors.cF0F0F0,
                onTap: () {
                },
              ),
              UIHelper.verticalSpace(24.w),
              Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'You don’t Have an account?',
                         style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                      ),
                      TextSpan(
                        text: ' Sign up',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                          color: AppColors.allPrimaryColor,
                          decoration: TextDecoration.underline
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                              NavigationService.navigateTo(Routes.signUpScreen);
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
