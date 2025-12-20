import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/common_text_container.dart';
import '../../../../../../common/custom_button.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/ui_helpers.dart';

class SubjectCard extends StatelessWidget {
  SubjectCard({super.key});
  final List<Map<String, String>> subjectDetails = [
    {'label': 'Subject Name', 'value': 'Science'},
    {'label': 'Assigned Teacher', 'value': 'Ms. Sara Levy'},
    {'label': 'Create Class Date', 'value': '12/03/2025'},
    {'label': 'Total Lessons Conducted', 'value': '12'},
  ];
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      color: AppColors.cFFFFFF,
      child: Padding(
        padding:EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Subject Details',
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            UIHelper.verticalSpaceSmall,
            Container(
              height: 110.h,
              child: ListView.builder(
                itemCount: subjectDetails.length,
                itemBuilder: (context, index) {
                  final item = subjectDetails[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item['label']!,
                          style: TextFontStyle.textFontStyleFigtree14W400
                              .copyWith(color: AppColors.c595C53, fontSize: 16.sp),
                        ),
                        Text(
                          item['value']!,
                          style: TextFontStyle.textFontStyleFigtreeMedium14W500
                              .copyWith(color: AppColors.c3D3C36, fontSize: 16.sp),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            UIHelper.verticalSpaceSmall,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Subject Status',
                  style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c595C53,
                    fontSize: 16.sp,
                  ),
                ),
                CommonTextContainer(
                  name: "In Progress",
                  bgColor: AppColors.c99EFC4,
                  textStyle: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c002A15,
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(24.h),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onTap: () => Navigator.pop(context),
                    name: "Change Teacher",
                    bgColor: AppColors.cFFFFFF,
                    borderColor: AppColors.cDFE3E8,
                    textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(color: AppColors.c1F2120),
                  ),
                ),
                UIHelper.horizontalSpace(16.w),
                Expanded(
                  child: CustomButton(
                    onTap: () {},
                    name: "Edit Subject",
                    bgColor: AppColors.cFFFFFF,
                    borderColor: AppColors.cDFE3E8,
                    textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(color: AppColors.c1F2120),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}