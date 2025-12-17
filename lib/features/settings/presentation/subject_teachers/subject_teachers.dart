import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/widgets/all_subject_teachers_widget.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/widgets/assigned_teachers_widged.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

import '../../../../gen/colors.gen.dart';

class SubjectTeachers extends StatelessWidget {
  const SubjectTeachers({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          AssignedTeachersWidged(),
          UIHelper.horizontalSpaceMedium,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomButton(
              onTap: AboutDialog.adaptive,
              name: 'Add New Subject',
              fontSize: 14.sp,
              fontColor: AppColors.cFFFFFF,
              icon: Icon(Icons.add, color: AppColors.cFFFFFF, size: 20.sp),
            ),
          ),
          UIHelper.verticalSpace(24),
          AllSubjectTeachersWidget(),
        ],
      ),
    );
  }
}
