import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_progress_appbar.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../widgets/step_header.dart';

class PendingScreen extends StatefulWidget {
  const PendingScreen({super.key});

  @override
  State<PendingScreen> createState() => _PendingScreenState();
}

class _PendingScreenState extends State<PendingScreen> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      appBar: StepProgressAppBar(
        currentStep: 4,
         totalSteps: 4,
         ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Container(
                  width: 232.w,
                  height: 125.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Placeholder(),
                ),
              ),
              UIHelper.verticalSpaceLarge,
              Center(
                child: Container(
                  width: 120.w,
                  height: 120.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.r),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        Icons.sync,
                        size: 80,
                        color: AppColors.c1E88E5,
                      ),
                      const Icon(
                        Icons.check,
                        size: 56,
                        color: AppColors.c3D3C36,
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(20.h),
              Text('Requested Submitted',
                style: TextFontStyle.textFontStyleFigtreeSamiBold24W600.copyWith(
                  fontSize: 20.sp,
                  color: AppColors.c333030,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              Text("Your request to join this class has been submitted successfully. "
              "The Homeroom teacher will review and approve your request. "
                  "You will receive a notification once your access is granted.",
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  color: AppColors.c717171,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}