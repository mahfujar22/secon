import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';

import '../../common/custom_reaction_title.dart';
import '../../gen/colors.gen.dart';
import '../../helpers/ui_helpers.dart';

class RecentActionsWidgets extends StatelessWidget {
  const RecentActionsWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      color: AppColors.cFFFFFF,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.timer_outlined, color: AppColors.c3D3C36),
                UIHelper.horizontalSpace(6.w),
                Text(
                  'Recent Actions',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(color: AppColors.c3D3C36, fontSize: 16.sp),
                ),
              ],
            ),
            UIHelper.verticalSpace(10.h),
            ActionHistoryCard(
              title: 'Values Wheel - Selected: Patience',
              subTitle: 'Nov 16, 02:15 PM',
              points: '+2 pts',
              onTap: () {},
            ),
            UIHelper.verticalSpace(10.h),
            ActionHistoryCard(
              title: 'Values Wheel - Selected: Patience',
              subTitle: 'Nov 16, 02:15 PM',
              points: '+2 pts',
              onTap: () {},
            ),
            UIHelper.verticalSpace(10.h),
            ActionHistoryCard(
              title: 'Values Wheel - Selected: Patience',
              subTitle: 'Nov 16, 02:15 PM',
              points: '+2 pts',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
