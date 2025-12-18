import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/common_arow_back_widgets.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/common/custom_text_field.dart';
import 'package:yanivash/common/custom_text_field_one.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _birthDayTEController = TextEditingController();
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
              UIHelper.verticalSpace(55.w),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonArrowBackWidgets(
                      onTap: (){
                        NavigationService.goBackCall();
                      },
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
                  "Create your Account",
                  textAlign: TextAlign.center,
                   style: TextFontStyle.textFontStyleFigtreeSamiBold24W600,
                ),
              ),
              UIHelper.verticalSpace(4.h),
              Center(
                child: Text(
                  "Join Derech Erets and Start building a values- driven classroom experience. ",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400,
                ),
              ),
              UIHelper.verticalSpaceSemiLarge,
              Text(
                "Full Name",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextField(
                controller: _nameTEController,
                hintText: 'Enter your full name',
              ),
              UIHelper.verticalSpaceMedium,
              Text(
                "Email Address",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextField(
                controller: _emailTEController,
                hintText: 'Enter your email address',
              ),
              UIHelper.verticalSpaceMedium,
              Text(
                "Date of Birth",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextFromField(
                controller: _birthDayTEController,
                hintText: 'DD/MM/YYYY',
                suffixIcon: Icons.date_range,
                suffixIconColor: AppColors.c6B6B6B,
                onSuffixTap: () {},
              ),
              UIHelper.verticalSpaceSmall,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Transform.translate(
                    offset: const Offset(0, -4),
                    child: Checkbox(
                      value: isChecked,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      onChanged: (value) {
                        setState(() {
                          isChecked = value!;
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'I agree to the ',
                                style: TextFontStyle.textFontStyleFigtreeRegular16W400,
                              ),
                              TextSpan(
                                text: 'Terms of Service',
                                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                                  color: AppColors.allPrimaryColor,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {},
                              ),
                            ],
                          ),
                        ),
                        UIHelper.verticalSpace(2.h),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'and ',
                                style: TextFontStyle.textFontStyleFigtreeRegular16W400,
                              ),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                                  color: AppColors.allPrimaryColor,
                                  decoration: TextDecoration.underline,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {},
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),


              UIHelper.verticalSpace(32.h),
              CustomButtonTow(
                name: 'Continue',
                onCallBack: () {
                   NavigationService.navigateTo(Routes.emailVerification);
                  // log("Sign in Called");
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
