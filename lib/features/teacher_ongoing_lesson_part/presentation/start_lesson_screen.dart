
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/common_arow_back_widgets.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/custom_button.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class StartLessonScreen extends StatefulWidget {
  const StartLessonScreen({super.key});

  @override
  State<StartLessonScreen> createState() => _StartLessonScreenState();
}

class _StartLessonScreenState extends State<StartLessonScreen> {
  String? selectedSubject;
  String? selectedDuration;

  final List<String> subjects = ['Mathmatics', 'English', 'Science', 'History'];

  final List<String> duration = [
    '30 Minutes',
    '45 Minutes',
    '60 Minutes',
    '90 Minutes',
    'Custom',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      appBar: AppBar(
        leading: CommonArrowBackWidgets(
          onTap: () {
            Navigator.pop(context);
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Derech Erets',
              style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                color: AppColors.c2E3227,
              ),
            ),
            Text(
              'Technion Isreal Institute of Tec...',
              style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                fontSize: 12.sp,
                color: AppColors.c595C53,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
        child: Column(
          children: [
            UIHelper.verticalSpaceMedium,
            Container(
              width: 370.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.cDFE3E8,
              ),
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Start a New Lesson',
                              style: TextFontStyle
                                  .textFontStyleFigtreeMedium14W500
                                  .copyWith(
                                    fontSize: 16.sp,
                                    color: AppColors.c3D3C36,
                                  ),
                            ),
                            Text(
                              'Class name - Grade 8',
                              style: TextFontStyle
                                  .textFontStyleFigtreeRegular16W400
                                  .copyWith(
                                    fontSize: 14.sp,
                                    color: AppColors.c595C53,
                                  ),
                            ),
                          ],
                        ),
                        Icon(
                          Icons.play_circle_filled,
                          size: 32.sp,
                          color: AppColors.c3D3C36,
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(32.h),
                    Row(
                      children: [
                        Icon(Icons.menu_book, color: AppColors.c3D3C36),
                        UIHelper.horizontalSpace(8.w),
                        Text(
                          'Select Subject',
                          style: TextFontStyle.textFontStyleFigtreeMedium14W500
                              .copyWith(color: AppColors.c2E3227),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(8.h),
                    GestureDetector(
                      onTap: _showSubjectBottomSheet,
                      child: AbsorbPointer(
                        child: TextFormField(
                          decoration: _inputDecoration(
                            hint: selectedSubject ?? 'Choose a subject',
                            suffixIcon: Icons.keyboard_arrow_down,
                          ),
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(16.h),
                    Row(
                      children: [
                        Icon(Icons.timelapse, color: AppColors.c3D3C36),
                        UIHelper.horizontalSpace(8.w),
                        Text(
                          'Lesson Durotion (Optional)',
                          style: TextFontStyle.textFontStyleFigtreeMedium14W500
                              .copyWith(color: AppColors.c2E3227),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(8.h),
                    GestureDetector(
                      onTap: _showTimeBottomSheet,
                      child: AbsorbPointer(
                        child: TextFormField(
                          decoration: _inputDecoration(
                            hint: selectedDuration ?? 'Choose duration',
                            suffixIcon: Icons.keyboard_arrow_down,
                          ),
                        ),
                      ),
                    ),
                     UIHelper.verticalSpace(32.h),
                     Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: CustomIconButton(
                            onTap: () {  }, 
                            title: 'Cancle', 
                            icon: Icons.close, 
                            backgroundColor: AppColors.cFFFFFF, 
                            borderColor: AppColors.cDFE3E8, 
                            textColor: AppColors.c3D3C36, 
                            iconColor: AppColors.c3D3C36,
                            ),
                          ),
                          UIHelper.horizontalSpace(8.w),
                           Expanded(
                            child: CustomIconButton(
                            onTap: () { 
                              NavigationService.navigateTo(Routes.ongoingLesson);
                             }, 
                            title: 'Start Lesson', 
                            icon: Icons.play_circle_filled, 
                            backgroundColor: AppColors.allPrimaryColor, 
                            borderColor: AppColors.allPrimaryColor, 
                            textColor: AppColors.cFFFFFF, 
                            iconColor: AppColors.cFFFFFF,
                            ),
                          ),
                      ],
                     ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint, IconData? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
        fontSize: 14.sp,
        color: AppColors.c919191,
      ),
      suffixIcon: suffixIcon != null
          ? Icon(suffixIcon, color: AppColors.c919191)
          : null,
      filled: true,
      fillColor: AppColors.cFFFFFF,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: subjects.map((subject) {
              return ListTile(
                title: Text(
                  subject,
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(color: AppColors.c2E3227),
                ),
                onTap: () {
                  setState(() {
                    selectedSubject = subject;
                  });
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _showTimeBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: duration.map((time) {
              return ListTile(
                title: Text(
                  time,
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                ),
                onTap: () {
                  setState(() {
                    selectedDuration = time;
                  });
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

