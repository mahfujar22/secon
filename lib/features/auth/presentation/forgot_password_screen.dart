
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/common_arow_back_widgets.dart';
import 'package:yanivash/common/custom_button_tow.dart';
import 'package:yanivash/common/custom_text_field_one.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';


class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor:AppColors.cFFFFFF,
    /*  appBar: AppBar(
        leading: CircleAvatar(
          radius: 18.r,
          backgroundColor: AppColor.cEEEEEE,
          child: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: (){
              NavigationService.goBackCall();
            },
          ),
        ),
      ),*/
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
                  "Forgot Password",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeBold24W600,
                ),
              ),
              UIHelper.verticalSpace(4.h),
              Center(
                child: Text(
                  "Enter your email to reset your password and get back making change",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400,
                ),
              ),
              UIHelper.verticalSpaceSemiLarge,
              Text(
                "Email Address",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500,
              ),
              UIHelper.verticalSpaceSmall,
              CommonTextField(
                controller: _emailTEController,
                hintText: 'Enter Your Email',
              ),
              UIHelper.verticalSpace(32.h),
              CustomButtonTow(
                name: 'Continue',
                onCallBack: () {
                   NavigationService.navigateTo(Routes.oTPInputScreen);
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
