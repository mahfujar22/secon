import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class StepHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const StepHeader({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 18.r,
          backgroundColor: AppColors.cEEEEEE,
          child: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: (){
              NavigationService.goBackCall();
            },
          ),
        ),
        UIHelper.horizontalSpace(20.h),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: currentStep / totalSteps,
              minHeight: 8,
              backgroundColor: AppColors.cF3F3F3,
              valueColor: AlwaysStoppedAnimation(
                AppColors.allPrimaryColor,
              ),
            ),
          ),
        ),
        UIHelper.horizontalSpace(20.h),
        Text(
          "Step $currentStep/$totalSteps",
          style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
            color: AppColors.c514E4C,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
