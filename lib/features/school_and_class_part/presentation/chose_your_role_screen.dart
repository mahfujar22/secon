import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/school_and_class_part/widgets/custom_button_three.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_header.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_progress_appbar.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class ChoseYourRoleScreen extends StatefulWidget {
  const ChoseYourRoleScreen({super.key});

  @override
  State<ChoseYourRoleScreen> createState() => _ChoseYourRoleScreenState();
}

class _ChoseYourRoleScreenState extends State<ChoseYourRoleScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
       appBar: StepProgressAppBar(
        currentStep: 2,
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
                  "Choose Your Role",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeSamiBold24W600.copyWith(
                    fontSize: 20.sp,
                    color: AppColors.c333030,
                  ),
                ),
              ),
              UIHelper.verticalSpace(4.w),
              Center(
                child: Text(
                  "Select your role carefully to continue setting up your class smoothly.",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                    color: AppColors.c717171,
                  ),
                ),
              ),
              UIHelper.verticalSpaceMediumLarge,
              Container(
                width: 335.w,
                decoration: BoxDecoration(
                  color: AppColors. cDFE3E8,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    UIHelper.verticalSpace(20.w),
                    Container(
                      width: 72.w,
                      height: 72.w,
                      decoration: BoxDecoration(
                        color: AppColors.allPrimaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.people,
                        color: AppColors.cFFFFFF,
                        size: 40.sp,
                      ),
                    ),
                    UIHelper.verticalSpaceSmall,
                    Text(
                      "Homeroom Teacher",
                      textAlign: TextAlign.center,
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                        fontSize: 20.sp,
                        color: AppColors.c3D3C36,
                      ),
                    ),
                    UIHelper.verticalSpace(4.w),
                    Text(
                        "Create your won class,manage students,\n and assigns subjects.",
                        textAlign: TextAlign.center,
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.c595C53,
                        ),
                    ),
                    UIHelper.verticalSpaceSmall,
                    CustomButtonThree(
                      height: 44.h,
                      width: 295.w,
                      backgroundColor: AppColors.allPrimaryColor,
                      title: 'Continue',
                      onTap: () {
                        NavigationService.navigateTo(Routes.createYourSchool);
                      },
                      iconPath: '',
                    ),
                    UIHelper.verticalSpace(12.w),
                    Text(
                        "You'll create a new class and add students.",
                        textAlign: TextAlign.center,
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.c595C53,
                        ),
                    ),
                    UIHelper.verticalSpace(12.h),
                  ],
                ),
              ),
              UIHelper.verticalSpace(20.h),
              Container(
                width: 335.w,
                decoration: BoxDecoration(
                  color: AppColors. cDFE3E8,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Padding(
                  padding:  EdgeInsets.all(UIHelper.kDefaulutPadding()),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 72.w,
                        height: 72.w,
                        decoration: BoxDecoration(
                          color: AppColors.c1988EA,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.auto_stories,
                          color: AppColors.cFFFFFF,
                          size: 40.sp,
                        ),
                      ),
                      UIHelper.verticalSpaceSmall,
                      Text(
                        "Subject Teacher",
                        textAlign: TextAlign.center,
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                          fontSize: 20.sp,
                          color: AppColors.c3D3C36,
                        ),
                      ),
                      UIHelper.verticalSpace(4.h),
                      Text(
                          "join an existing class create by the homeroom teacher to teach your subjects.",
                          textAlign: TextAlign.center,
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.c595C53,
                        ),
                      ),
                      UIHelper.verticalSpaceSmall,
                      CustomButtonThree(
                        height: 44.h,
                        width: 295.w,
                        backgroundColor: AppColors.c1988EA,
                        title: 'Continue as subject Teacher',
                        onTap: () {
                          NavigationService.navigateTo(Routes.joinClass);
                        },
                        iconPath: '',
                      ),
                      UIHelper.verticalSpace(12.h),
                      Text(
                          "You'll need a class code from the homeroom Teacher.",
                          textAlign: TextAlign.center,
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.c595C53,
                        ),
                      ),
                      UIHelper.verticalSpace(12.h),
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
