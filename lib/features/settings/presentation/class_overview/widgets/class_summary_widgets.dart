import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/settings/presentation/class_overview/widgets/summary_container_widget.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class ClassSummaryWidgets extends StatelessWidget {
  const ClassSummaryWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      color: AppColors.cFFFFFF,
      child: Padding(
        padding:  EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Class Summary',
              style: TextFontStyle.textFontStyleFigtree16W600.copyWith(
                color: AppColors.c000000,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Row(
              children: [
                Expanded(
                  child: SummaryContainerWidget(
                    title: "03",
                    subtitle: "Total Subject",
                    icon: Icon(Icons.menu_book_sharp),
                  ),
                ),
                UIHelper.horizontalSpace(16.w),
                Expanded(
                  child: SummaryContainerWidget(
                    title: "03",
                    subtitle: "Total Teacher",
                    icon: Icon(
                      Icons.people_alt_outlined,
                      color: AppColors.cEA580C,
                    ),
                    bgicon: AppColors.cFFEDD5,
                    textStyle: TextFontStyle.textFontStyleFigtreeBold24W600
                        .copyWith(color: AppColors.cEA580C, fontSize: 16.sp),
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpaceMedium,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Class Name',
                  style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c595C53,
                    fontSize: 16.sp,
                  ),
                ),
                Text(
                  'Mathematics 101',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(color: AppColors.c3D3C36),
                ),
              ],
            ),
            UIHelper.verticalSpaceSmall,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Grade Level',
                  style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c595C53,
                    fontSize: 16.sp,
                  ),
                ),
                Text(
                  'Grade 8',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(color: AppColors.c3D3C36),
                ),
              ],
            ),
            UIHelper.verticalSpaceSmall,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Class Create Date',
                  style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c595C53,
                    fontSize: 16.sp,
                  ),
                ),
                Text(
                  '12/03/2025',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(color: AppColors.c3D3C36),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
