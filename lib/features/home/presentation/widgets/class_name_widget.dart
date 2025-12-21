import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/common/custom_outline_button.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/home/presentation/widgets/home_container_widget.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/toast.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class ClassNameWidget extends StatelessWidget {
  final VoidCallback onTap;

  const ClassNameWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      color: AppColors.cFFFFFF,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Class Name',
                      style: TextFontStyle.textFontStyleFigtree16W600.copyWith(
                        color: AppColors.c3D3C36,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'Grade 8',
                      style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                        color: AppColors.c595C53,
                      ),
                    ),
                  ],
                ),
                Container(height: 40.h, width: 40.w, child: Placeholder()),
              ],
            ),
            UIHelper.verticalSpace(16.sp),
            ContainerWidget(
              onTap: () => ToastUtil.showSuccessMessage("Total Point Clicked"),
              titleName: "Total Point",
              icon: Icons.mood_bad_outlined,
              iconContainerColor: AppColors.c1E88E5,
              iconColor: AppColors.cFFFFFF,
              number: "620",
              bgColor: AppColors.cBEDBFF,
              fontColor: AppColors.c595C53,
              fontNumColor: AppColors.c1E88E5,
              height: 64.h,
            ),
            UIHelper.verticalSpace(12.sp),
            ContainerWidget(
              onTap: () =>
                  ToastUtil.showSuccessMessage("Total Students Clicked"),
              titleName: "Total Students",
              icon: Icons.people_alt_outlined,
              iconContainerColor: AppColors.c00A63E,
              iconColor: AppColors.cFFFFFF,
              number: "256",
              bgColor: AppColors.cB9F8CF,
              fontColor: AppColors.c595C53,
              fontNumColor: AppColors.c00A63E,
                height: 64.h,
            ),
            UIHelper.verticalSpace(12.sp),
            ContainerWidget(
              onTap: () =>
                  ToastUtil.showSuccessMessage("Lessons Conducted Clicked"),
              titleName: "Lessons Conducted",
              icon: Icons.menu_book_sharp,
              iconContainerColor: AppColors.c9810FA,
              iconColor: AppColors.cFFFFFF,
              number: "23",
              bgColor: AppColors.cE9D4FF,
              fontColor: AppColors.c595C53,
              fontNumColor: AppColors.c9810FA,
                height: 64.h,
            ),
            UIHelper.verticalSpace(32.sp),
            CustomOutlineButton(
              onTap: () =>
                  ToastUtil.showSuccessMessage("View Students Clicked"),
              btnName: "View Students",
              fontColor: AppColors.c595C53,
              icon: Icon(Icons.people_alt_outlined, color: AppColors.c595C53),
              bgColor: AppColors.cDFE3E8,
            ),
            UIHelper.verticalSpace(16.sp),
            CustomOutlineButton(
              onTap: onTap,
              btnName: "Class Settings",
              fontColor: AppColors.c595C53,
              icon: Icon(Icons.settings_outlined, color: AppColors.c595C53),
              bgColor: AppColors.cDFE3E8,
            ),
            UIHelper.verticalSpace(16.sp),
            CustomButton(
              onTap: () => ToastUtil.showSuccessMessage("Start Lesson Clicked"),
              name: "Start Lesson",
              fontColor: AppColors.cFFFFFF,
              icon: Icon(Icons.play_arrow_outlined, color: AppColors.cFFFFFF),
              bgColor: AppColors.allPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
