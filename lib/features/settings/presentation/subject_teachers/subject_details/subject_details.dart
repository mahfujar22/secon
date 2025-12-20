import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/subject_details/widgets/lesson_overview.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/subject_details/widgets/manage_widget.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/subject_details/widgets/subject_card.dart';
import '../../../../../constants/text_font_style.dart';
import '../../../../../gen/colors.gen.dart';
import '../../../../../helpers/ui_helpers.dart';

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
    return SafeArea(
      child: Scaffold(
         appBar: AppBar(
            automaticallyImplyLeading: false,
            elevation: 1,
            toolbarHeight: 100.h,
            leading: Padding(
              padding:  EdgeInsets.only(left: 16.w),
              child: Column(
                children: [
                  UIHelper.verticalSpace(50.h),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColors.c2E3227,
                      size: 24.sp,
                    ),
                  ),
                ],
              ),
            ),
            title: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                UIHelper.verticalSpace(40.h),
                Text(
                  "Sent Invitations",
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    color: AppColors.c2E3227,
                    fontSize: 18.sp,
                  ),
                ),
              ],
            ),
          ),
        body: SingleChildScrollView(
          child: Column(
            // mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SubjectCard(),
          
              LesssonOverviewWidget(),
              ManageWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
