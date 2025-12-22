import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_header.dart';
import 'package:yanivash/features/school_and_class_part/widgets/step_progress_appbar.dart';
import 'package:yanivash/features/school_and_class_part/widgets/text_field.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart' show NavigationService;

class CreateYourSchoolScreen extends StatefulWidget {
  const CreateYourSchoolScreen({super.key});

  @override
  State<CreateYourSchoolScreen> createState() => _CreateYourSchoolScreenState();
}

class _CreateYourSchoolScreenState extends State<CreateYourSchoolScreen> {
  final TextEditingController _classNameTEController = TextEditingController();
  final List<String> selectedSubjects = [];

  // 🔹 Grade Dropdown
  String? selectedGrade;
  final List<String> grades = ['Grade 1', 'Grade 2', 'Grade 3', 'Grade 4'];

  // 🔹 Subjects (Multi Select)
  final List<String> subjects = [
    'Math',
    'English',
    'Science',
    'Bangla'
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
       appBar: StepProgressAppBar(
        currentStep: 3,
         totalSteps: 4,
         ),
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: SingleChildScrollView(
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
                    "Create Your Class",
                    textAlign: TextAlign.center,
                    style: TextFontStyle.textFontStyleFigtreeSamiBold24W600.copyWith(
                      fontSize: 20.sp,
                      color: AppColors.c333030,
                    ),
                  ),
                ),
                UIHelper.verticalSpace(4.h),
                Center(
                  child: Text(
                    "Set up first class in the school",
                    textAlign: TextAlign.center,
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                      color: AppColors.c717171,
                    ),
                  ),
                ),
                UIHelper.verticalSpaceSemiLarge,
                Text(
                  "Grade",
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    color: AppColors.c2E3227,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                DropdownButtonFormField<String>(
                  value: selectedGrade,
                  hint: const Text("Select grade"),
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: grades
                      .map(
                        (g) => DropdownMenuItem(
                      value: g,
                      child: Text(g),
                    ),
                  )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedGrade = value;
                    });
                  },
                  decoration: _inputDecoration(),
                ),
                UIHelper.verticalSpaceMedium,
                Text(
                  "Class Name",
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.c919191,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                CustomTextFromField(
                  controller: _classNameTEController,
                  hintText: "Enter class name",
                  prefixIcon: Icons.auto_stories,
                  prefixIconColor: AppColors.c919191,
                ),
                UIHelper.verticalSpaceMedium,
                Text(
                  "Subject You Teach",
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    color: AppColors.c2E3227,
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                GestureDetector(
                  onTap: () {
                    _showSubjectBottomSheet();
                  },
                  child: AbsorbPointer(
                    child: TextFormField(
                      decoration: _inputDecoration(
                        hint: selectedSubjects.isEmpty
                            ? "Choose one or more subjects you teach"
                            : selectedSubjects.join(', '),
                        suffixIcon: Icons.keyboard_arrow_down,
                      ),
                    ),
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                CustomButtonTow(
                  name: 'Continue',
                  onCallBack: () {
                    NavigationService.navigateTo(Routes.addStudents);
                    // log("Sign in Called");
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

  InputDecoration _inputDecoration({
    String? hint,
    IconData? prefixIcon,
    IconData? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
        fontSize: 14.sp,
        color: AppColors.c919191,
      ),
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon, color: AppColors.c919191)
          : null,

      suffixIcon: suffixIcon != null
          ? Icon(suffixIcon, color: AppColors.c919191)
          : null,
      filled: true,
      fillColor: AppColors.cFFFFFF,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: AppColors.cDDDDDD),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: AppColors.cDDDDDD),
      ),
    );
  }

  void _showSubjectBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape:  RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding:  EdgeInsets.all(16.r),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: subjects.map((subject) {
                  final isSelected = selectedSubjects.contains(subject);
                  return CheckboxListTile(
                    title: Text(subject),
                    value: isSelected,
                    onChanged: (value) {
                      setModalState(() {
                        if (value == true) {
                          selectedSubjects.add(subject);
                        } else {
                          selectedSubjects.remove(subject);
                        }
                      });
                      setState(() {});
                    },
                  );
                }).toList(),
              ),
            );
          },
        );
      },
    );
  }
}


