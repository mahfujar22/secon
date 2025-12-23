import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/text_widget.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class TermsConditions extends StatefulWidget {
  const TermsConditions({super.key});

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60.h,
        elevation: 1,
        title: Text(
          "Terms & Conditions",
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            color: AppColors.c2E3227,
            fontSize: 18.sp,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 32.h, 20.w, 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                text: 'Derech App — Terms & Conditions',
                subtext: "Last updated: December 6, 2025",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: '1. Acceptance of Terms',
                subtext:
            "By creating an account or using Derech App, you \nagree to follow these Terms & Conditions and our \nPrivacy Policy. If you do not agree, please do not use \nthe app."
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: '2. Purpose of the App',
                subtext:
           "Derech App is designed for teachers to: \nManage classes \nAdd students \nTrack values and behaviors \nRecord attendance \nUse timers \nMnanage classroom scoring \nThe app is intended for educational use only."
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: '3. User Responsibilities',
                subtext:
              "We collect the following personal information when \nyou use our app \nProvide accurate information \nKeep your login details secure \nUse the app only for lawful educational purposes  \nNot upload harmful, abusive, or illegal content \nNot misuse the app or attempt to access unauthorized data \nTeachers are responsible for entering and managing student data safely and responsibly."
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: '4. Student Data',
                subtext:
         "Students do not create accounts. \nAll student information is added and controlled by teachers. \nYou must follow your school’s policy regarding student data.\nYou may delete student data at any time.\nDerech App does not use student data for advertising or profiling."
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: '5. Ownership & License',
                subtext:
         "Derech App and all related materials (designs, \nfeatures, text, code, graphics) are owned by us. You \nreceive a limited, non-transferable license to use the \napp for classroom management.\nYou may not:\nCopy, modify, or resell the app\nReverse-engineer or attempt to access the app’s \nsource code"
           ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: '6. Limitation of Liability',
                subtext:
                "Derech App and all related materials (designs, \nfeatures, text, code, graphics) are owned by us. You \nreceive a limited, non-transferable license to use the \napp for classroom management.\nYou may not:\nCopy, modify, or resell the app\nReverse-engineer or attempt to access the app’s \nsource code"
           ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: '7. Updates to These Terms',
                subtext:
           "We may update these Terms occasionally. The \nupdated version will be posted with a new date. \nContinued use of the app means you accept the new \nTerms.."
              ),
              
             
              Center(
                child: Padding(
                  padding: EdgeInsets.all(26.w),
                  child: Text("App version 2.5.0",
                  style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c828282
                  ),),
                ),
              ),
             
            ],
          ),
        ),
      ),
    );
  }
}
