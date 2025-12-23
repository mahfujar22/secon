import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';

import '../../../common/common_arow_back_widgets.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';

class StepProgressAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  final int currentStep;
  final int totalSteps;
  final VoidCallback? onBack;

  const StepProgressAppBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.onBack,
  });

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    // double progress = currentStep / totalSteps;
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
       leading: CommonArrowBackWidgets(
          onTap: () {
            NavigationService.goBackCall();
          },
        ),
      titleSpacing: 0,
      title: Row(
        children: [
            UIHelper.horizontalSpace(10.w),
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
        UIHelper.horizontalSpace(20.w),
        Text(
          "Step $currentStep/$totalSteps",
          style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
            color: AppColors.c514E4C,
            fontWeight: FontWeight.w500,
          ),
        ),
        UIHelper.horizontalSpace(25.w),
        ],
      ),
      centerTitle: false,
    );
  }
}
