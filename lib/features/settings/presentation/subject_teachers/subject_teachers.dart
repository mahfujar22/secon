import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/widgets/all_subject_teachers_widget.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/widgets/assigned_teachers_widged.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/widgets/bottom_dialoge.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

import '../../../../gen/colors.gen.dart';

class SubjectTeachers extends StatefulWidget {
  const SubjectTeachers({super.key});

  @override
  State<SubjectTeachers> createState() => _SubjectTeachersState();
}

class _SubjectTeachersState extends State<SubjectTeachers> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AssignedTeachersWidged(),
            UIHelper.verticalSpace(20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomButton(
                onTap: () {
               BottomDialoge.show(context);
                },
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
      ),
    );
  }
}
