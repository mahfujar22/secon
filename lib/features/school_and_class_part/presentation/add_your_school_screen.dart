import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/school_and_class_part/widgets/custom_button.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_header.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_progress_appbar.dart';
import 'package:yanivash/features/school_and_class_part/widgets/text_field.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class AddYourSchoolScreen extends StatefulWidget {
  const AddYourSchoolScreen({super.key});

  @override
  State<AddYourSchoolScreen> createState() => _AddYourSchoolScreenState();
}

class _AddYourSchoolScreenState extends State<AddYourSchoolScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _cityTEController = TextEditingController();
  final TextEditingController _instituteTEController = TextEditingController();
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      appBar: StepProgressAppBar(
        currentStep: 1,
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
                  "Add Your School",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleManropeSemiBold20W600,
                ),
              ),
              UIHelper.verticalSpace(4.w),
              Center(
                child: Text(
                  "Enter your school details to get started",
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(color: AppColors.c717171),
                ),
              ),
              UIHelper.verticalSpaceSemiLarge,
              Text(
                "School Name",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c2E3227,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              CustomTextFromField(
                controller: _emailTEController,
                hintText: "Enter School name",
                prefixIcon: Icons.location_city_rounded,
                prefixIconColor: AppColors.c919191,
              ),
              UIHelper.verticalSpaceMedium,
              Text(
                "City",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c2E3227,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              CustomTextFromField(
                controller: _cityTEController,
                hintText: "Enter city name",
                prefixIcon: Icons.opacity,
                prefixIconColor: AppColors.c919191,
              ),
              UIHelper.verticalSpaceMedium,
              Text(
                "Institution Symbol",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c2E3227,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              CustomTextFromField(
                controller: _instituteTEController,
                hintText: "#Enter 6-digit your school Symbol ",
              ),
              UIHelper.verticalSpaceMedium,
              Text(
                "Upload Logo",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c2E3227,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              CustomButtonTwo(
                backgroundColor: AppColors.cF3F3F3,
                title: 'UPLoad School Logo',
                iconPath: '',
                onTap: () {},
              ),
              UIHelper.verticalSpaceSmall,
              Text(
                "The school logo should be uploaded only once by the first Homeroom Teacher.Other Teacher can Skip this part",
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 12,
                  color: AppColors.c595C53,
                ),
              ),
              UIHelper.verticalSpace(44.h),
              CustomButtonTow(
                name: 'Continue',
                onCallBack: () {
                  NavigationService.navigateTo(Routes.choseYourRole);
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
