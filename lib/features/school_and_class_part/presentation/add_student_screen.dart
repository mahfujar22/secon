import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_progress_appbar.dart';
import '../../../common/custom_button_two.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart' show NavigationService;
import '../../../helpers/ui_helpers.dart';
import '../widgets/step_header.dart';
import '../widgets/text_field.dart';


class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final TextEditingController _nameOneTEController = TextEditingController();
  final TextEditingController _nameTwoTEController = TextEditingController();
  final TextEditingController _nameThreeTEController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
       appBar: StepProgressAppBar(
        currentStep: 4,
         totalSteps: 4,
         ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 232.w,
                    height: 125.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: const Placeholder(),
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                Center(
                  child: Text(
                    "Add Students",
                    textAlign: TextAlign.center,
                    style: TextFontStyle.textFontStyleFigtreeSamiBold24W600
                        .copyWith(
                      fontSize: 20.sp,
                      color: AppColors.c333030,
                    ),
                  ),
                ),
                UIHelper.verticalSpace(4.h),
                Center(
                  child: Text(
                    "Add your student details to complete the set up. "
                        "You can add them now or later",
                    textAlign: TextAlign.center,
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400
                        .copyWith(color: AppColors.c717171),
                  ),
                ),
                UIHelper.verticalSpaceSemiLarge,
                Row(
                  children: [
                    Expanded(
                      child: _inputField(
                        label: "First Name (English)",
                        hint: "first name",
                      ),
                    ),
                    UIHelper.horizontalSpaceSmall,
                    Expanded(
                      child: _inputField(
                        label: "Last Name (English)",
                        hint: "last name",
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpaceMedium,
                Row(
                  children: [
                    Expanded(
                      child: _inputField(
                        label: "First Name (Hebrew)",
                        hint: "שם פרטי",
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    UIHelper.horizontalSpaceSmall,
                    Expanded(
                      child: _inputField(
                        label: "Last Name (Hebrew)",
                        hint: "שם משפחה",
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpaceMedium,
                Row(
                  children: [
                    Expanded(
                      child: _dropdownField(
                        label: "Gender",
                      ),
                    ),
                    UIHelper.horizontalSpaceSmall,
                    Expanded(
                      child: _inputField(
                        label: "Date of Birth",
                        hint: "dd/mm/yyyy",
                        icon: Icons.calendar_today_outlined,
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpaceMedium,
                addStudentButton(
                  onTap: () {
                  },
                ),
                UIHelper.verticalSpace(24.h),
                Text(
                  'Add Students (3)',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    color: AppColors.c2E3227,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                Container(
                  width: 335.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: AppColors.cF0F0F0,
                  ),
                  child: Padding(
                    padding:  EdgeInsets.all(16.r),
                    child: Column(
                      children: [
                        CustomTextFromField(
                          controller: _nameOneTEController,
                          hintText: "Alex Row (Male . 4 Years)",
                          prefixIcon: Icons.pending_outlined,
                          suffixIcon: Icons.delete_outline,
                          suffixIconColor: AppColors.cFF4842,
                          prefixIconColor: AppColors.c919191,
                        ),
                        UIHelper.verticalSpaceSmall,
                        CustomTextFromField(
                          controller: _nameTwoTEController,
                          hintText: "Alex Row (Male . 4 Years)",
                          prefixIcon: Icons.pending_outlined,
                          suffixIcon: Icons.delete_outline,
                          suffixIconColor: AppColors.cFF4842,
                          prefixIconColor: AppColors.c919191,
                        ),
                        UIHelper.verticalSpaceSmall,
                        CustomTextFromField(
                          controller: _nameThreeTEController,
                          hintText: "Alex Row (Male . 4 Years)",
                          prefixIcon: Icons.pending_outlined,
                          suffixIcon: Icons.delete_outline,
                          suffixIconColor: AppColors.cFF4842,
                          prefixIconColor: AppColors.c919191,
                        ),
                      ],
                    ),
                  ),
                ),
                UIHelper.verticalSpace(44.h),
                CustomButtonTow(
                  name: 'Finished SetUp',
                  onCallBack: () {
                    NavigationService.navigateTo(Routes.homeScreen);

                  },
                  context: context,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _inputField({
    required String label,
    required String hint,
    TextDirection textDirection = TextDirection.ltr,
    IconData? icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            color: AppColors.c2E3227,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          textDirection: textDirection,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextFontStyle.textFontStyleFigtreeRegular16W400
                .copyWith(fontSize: 14.sp, color: AppColors.c919191),
            suffixIcon: icon != null ? Icon(icon, size: 18) : null,
            filled: true,
            fillColor: AppColors.cFFFFFF,
            contentPadding:
            EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColors.cF0F0F0,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: AppColors.c333030,
                width: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _dropdownField({
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            color: AppColors.c2E3227,
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          items: const [
            DropdownMenuItem(value: "Male", child: Text("Male")),
            DropdownMenuItem(value: "Female", child: Text("Female")),
          ],
          onChanged: (value) {},
          decoration: InputDecoration(
            hintText: "Select",
            hintStyle: TextFontStyle.textFontStyleFigtreeRegular16W400
                .copyWith(fontSize: 14.sp, color: AppColors.c919191),
            filled: true,
            fillColor: AppColors.cF0F0F0,
            contentPadding:
            EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }




  Widget addStudentButton({
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16.r),
        decoration: BoxDecoration(
          color:  AppColors.allPrimaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color:  AppColors.allPrimaryColor.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children:  [
            Icon(
              Icons.add,
              color: AppColors.allPrimaryColor,
              size: 20,
            ),
            SizedBox(width: 8),
            Text(
              "Add Student",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.allPrimaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}