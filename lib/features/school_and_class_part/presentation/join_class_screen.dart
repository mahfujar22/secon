import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_progress_appbar.dart';

import '../../../common/custom_button_two.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart' show UIHelper;
import '../widgets/step_header.dart';
import '../widgets/text_field.dart';

class JoinClassScreen extends StatefulWidget {
  const JoinClassScreen({super.key});

  @override
  State<JoinClassScreen> createState() => _JoinClassScreenState();
}

class _JoinClassScreenState extends State<JoinClassScreen> {

  final TextEditingController _instituteTEController = TextEditingController();
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
       appBar: StepProgressAppBar(
        currentStep: 3,
         totalSteps: 4,
         ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              UIHelper.verticalSpaceSmall,
              Center(
                child: Text(
                  "Join a Class",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeSamiBold24W600.copyWith(
                    fontSize: 20.sp,
                    color: AppColors.c333030,
                  )
                ),
              ),
              UIHelper.verticalSpace(4.h),
              Center(
                child: Text(
                  "join an existing class with a class code",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                    color: AppColors.c717171,
                  ),
                ),
              ),
              UIHelper.verticalSpaceSemiLarge,
              Text(
                "Class Code",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c2E3227,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              CustomTextFromField(
                controller: _instituteTEController,
                hintText: "# ENTER THE CLASS CODE ",
              ),
              UIHelper.verticalSpace(6.h),
              Text(
                  'Get this code form your homeroom teacher',
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.c595C53,
                ),
              ),
              UIHelper.verticalSpaceMedium,
              Container(
                height: 122.h,
                width: 335.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  color: AppColors.cBAE6FD.withOpacity(0.2),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Padding(
                       padding:  EdgeInsets.only(left: 17.83,top: 17.83),
                       child: Container(
                         width: 18,
                         height:18,
                         child: Icon(
                          Icons.check_circle,
                          color: AppColors.c3D3C36,
                         ),
                       ),
                     ),
                    UIHelper.horizontalSpaceSmall,
                    Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIHelper.verticalSpaceMedium,
                            Text( 'Homeroom Teacher Approval Required',
                            style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                              color: AppColors.c6B6B6B,
                             
                            ),
                            ),
                            UIHelper.verticalSpace(6.h),
                            Text('The homeroom teacher will review and approve your request '
                                'before you can access the class.',
                              style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                                color: AppColors.c595C53,
                                fontSize: 14.sp,
                              ),
                            ),
                          ],
                        ),
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpace(44.h),
              CustomButtonTow(
                name: 'Submit Request',
                onCallBack: () {
                  NavigationService.navigateTo(Routes.pendingClass);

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