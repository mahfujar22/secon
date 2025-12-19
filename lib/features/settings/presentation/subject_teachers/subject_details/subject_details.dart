import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/subject_details/widgets/lesson_overview.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/subject_details/widgets/manage_widget.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/subject_details/widgets/subject_card.dart';
import '../../../../../constants/text_font_style.dart';
import '../../../../../gen/colors.gen.dart';

class SubjectDetails extends StatelessWidget {
  SubjectDetails({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SubjectDetails();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        // mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: AppBar(
              title: Text(
                "Subject Details",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c2E3227,
                  fontSize: 18.sp,
                ),
              ),
              elevation: 1,
              toolbarHeight: 80,
            ),
          ),
          SubjectCard(),
      
          LesssonOverviewWidget(),
          ManageWidget(),
        ],
      ),
    );
  }
}
