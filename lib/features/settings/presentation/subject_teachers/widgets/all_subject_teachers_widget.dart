import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/widgets/all_subject_teachers_card.dart';
import '../../../../../constants/text_font_style.dart';
import '../../../../../gen/colors.gen.dart';
import '../../../../../helpers/ui_helpers.dart';

class AllSubjectTeachersWidget extends StatelessWidget {
  AllSubjectTeachersWidget({super.key});
  final List<Map<String, String>> teachers = [
    {
      'name': 'Marvin McKinney',
      'email': 'rachel.green@gmail.com',
      'date': 'Joined: 12/03/2025',
    },
    {
      'name': 'Savannah Nguyen',
      'email': 'rachel.green@gmail.com',
      'date': 'Joined: 12/03/2025',
    },
    {
      'name': 'Cody Fisher',
      'email': 'rachel.green@gmail.com',
      'date': 'Joined: 12/03/2025',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'All Subject Teachers',
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.c000000,
                ),
              ),
              Text(
                'View and manage teachers attached \nto this class',
                style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                  color: AppColors.c595C53,
                ),
              ),
              UIHelper.verticalSpace(20.h),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: teachers.length,
                itemBuilder: (context, index) {
                  final teacher = teachers[index];

                  return Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: AllSubjectTeachersCard(
                      name: teacher['name']!,
                      email: teacher['email']!,
                      date: teacher['date']!,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
