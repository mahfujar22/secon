import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class ActionHistoryCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final String points;
  final Color pointsColor;
  final VoidCallback? onTap;

  const ActionHistoryCard({
    super.key,
    required this.title,
    required this.subTitle,
    required this.points,
    this.pointsColor = const Color(0xFF28A745),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColors.cF4F6F8,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                      fontSize: 14.sp,
                      //color: const Color(0xFF455A64),
                      color: AppColors.c595C53,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subTitle,
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                      fontSize: 1.sp,
                      //color: Colors.grey.shade500,
                      color: AppColors.c919191,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              points,
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                color: pointsColor,
                //color: AppColors.c00A63E,

              ),
            ),
          ],
        ),
      ),
    );
  }
}