import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/text_widget.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60.h,
        elevation: 1,
        title: Text(
          "Privacy Policy",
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
                text: 'Privacy Statement',
                subtext: "Last updated: December 6, 2025",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: 'Information We Collect',
                subtext:
                    "We collect the following personal information when you use our app: \nTeacher name, email, and login details. \nSchool name or class name (if provided). \nStudent names (Hebrew & English) added by the teacher. \nValues, behavior scores, attendance, or classroom points assigned to students \nBooking History \nOptional: Date of Birth, Gender",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: 'Usage Data',
                subtext:
                    "When you use the app, we may collect: \nDevice information (model, OS, browser type) \nIP address App usage logs (pages visited, buttons clicked) \nError reports and crash data",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: 'Cookies & Tracking',
                subtext:
                    "If using the web version, we may use cookies to: \nKeep you signed in \nImprove user experience \nAnalyze usage patterns",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: 'Sharing of Information',
                subtext:
                    "We do not sell, rent, or trade user or student data.\nWe may share data only with: \nService providers (secure hosting, analytics, \nauthentication) \nLegal authorities if required by law \nSuccessor organizations in case of merger or \nacquisition, with continued privacy protections",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: 'Student Data Protection',
                subtext:
                    "Derech App is designed for educational use.  \nStudent-related information (names, behaviors, values, \nattendance) is: \nControlled entirely by the teacher \nAccessible only to authorized users \nNever shared with advertisers Never shown publicly",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: 'Data Retention',
                subtext:
                    "We retain data only as long as necessary to: \nMaintain teacher accounts \nProvide the classroom management features \nComply with legal requirements \nTeachers may delete classes or students at any time.",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: 'Children’s Privacy',
                subtext:
                    "Derech App is intended for use by teachers, not by \nchildren directly. \nStudents do not create accounts, and the app does \nnot collect student contact information unless \nvoluntarily provided by the teacher. \nIf you believe we have accidentally collected \nunauthorized data, contact us immediately for \nremoval",
              ),
              UIHelper.verticalSpace(20.h),
              TextWidget(
                text: 'Policy Updates',
                subtext:
                    "We may update this Privacy Policy from time to time. Updated versions will be posted with a new “Last Updated” date. Continued use of the app means you accept the updated policy.",
              ),

              Center(
                child: Padding(
                  padding: EdgeInsets.all(26.w),
                  child: Text(
                    "App version 2.5.0",
                    style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                      color: AppColors.c828282,
                    ),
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
