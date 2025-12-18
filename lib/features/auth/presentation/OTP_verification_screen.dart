import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:yanivash/common/common_arow_back_widgets.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class OTPVerificationScreen extends StatefulWidget {
  const OTPVerificationScreen({super.key});

  @override
  State<OTPVerificationScreen> createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      // appBar: AppBar(
      //   backgroundColor: AppColor.cFFFFFF,
      //   leading: CommonArrowBackWidgets(
      //     onTap: (){
      //       NavigationService.goBackCall();
      //     },
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(UIHelper.kDefaulutPadding()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(55.h),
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
                  "OTP Verification",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                    fontSize: 24.sp,
                    color: AppColors.c3D3C36,
                  ),
                ),
              ),
              UIHelper.verticalSpace(4.h),
              Center(

                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'To ensure the safety and reliability of our community, please enter the 4-digit OTP sent to ',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400,
                      ),
                      TextSpan(
                        text: ' md@gmail.com',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                          color: AppColors.allPrimaryColor,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            //  NavigationService.navigateTo(Routes.signUpScreen);
                          },
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpaceSemiLarge,
              PinCodeTextField(
                appContext: context,
                length: 4,
                obscureText: false,
                animationDuration: const Duration(milliseconds: 200),
                enableActiveFill: true,
                textStyle: TextFontStyle.textFontStyleFigtree16W600.copyWith(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                ),
                onCompleted: (v) {
                  print("Completed");
                },
                onChanged: (value) {},
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: 70,
                  fieldWidth: 70,
                  activeFillColor: AppColors.c595C53,
                  inactiveFillColor: AppColors.cDDDDDD,
                 selectedFillColor: AppColors.c3D3C36,
                  activeColor: AppColors.cFFFFFF,
                  inactiveColor: Colors.transparent,
                  selectedColor: Colors.blue,
                  borderWidth: 0,
                ),
                backgroundColor: Colors.transparent,
              ),
              UIHelper.verticalSpace(32.h),
              CustomButtonTow(
                name: 'Verify',
                onCallBack: () {
                   NavigationService.navigateTo(Routes.setPasswordScreen);

                },
                context: context,
              ),
              UIHelper.verticalSpace(32.w),
              Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Did not received an email ?',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400,
                      ),
                      TextSpan(
                        text: ' Resent',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                          color: AppColors.allPrimaryColor,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            //  NavigationService.navigateTo(Routes.signUpScreen);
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
