import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../../../../gen/colors.gen.dart';

class LesssonOverviewWidget extends StatelessWidget {
  LesssonOverviewWidget({super.key});

  final List<Map<String, String>> lesson = [
    {'date': '02 Oct 2025', 'point': '80/120', 'note': 'See note'},
    {'date': '10 Oct 2025', 'point': '100/120', 'note': 'See note'},
    {'date': '16 Oct 2025', 'point': '110/120', 'note': 'See note'},
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Lesson Overview',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 18.sp,
                color: AppColors.c000000,
              ),
            ),
            Text(
              'Track lesson performance, points, and class progress in one place.',
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
              ),
            ),

            UIHelper.verticalSpace(20.h),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Lesson Date',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Total Points',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                  ),
                ),
                Text(
                  'Notes',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                ),
              ],
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: lesson.length,
              itemBuilder: (context, index) {
                final lessonItem = lesson[index];

                return Column(
                  children: [
                    UIHelper.verticalSpace(12.h),
                    Divider(color: AppColors.cF0F0F0, thickness: 2),
                    UIHelper.verticalSpace(6.h),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            lessonItem['date']!,
                            style: TextFontStyle.textFontStyleFigtree14W400
                                .copyWith(color: AppColors.c595C53),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(
                            lessonItem['point']!,
                            style: TextFontStyle.textFontStyleFigtree14W400
                                .copyWith(color: AppColors.c595C53),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            //  print('Tapped on note for ${lessonItem['date']}');
                          },
                          child: Text(
                            lessonItem['note']!,
                            style: TextFontStyle.textFontStyleFigtree14W400
                                .copyWith(
                                  color: AppColors.c2F80ED,
                                  decoration: TextDecoration.underline,
                                  decorationThickness: 1.5,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
