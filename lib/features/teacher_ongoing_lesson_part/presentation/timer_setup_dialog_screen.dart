import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../common/common_text_container.dart';
import '../../../constants/text_font_style.dart';

class TimerSetupDialog extends StatelessWidget {
  const TimerSetupDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.cF4F6F8, width: 1),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            UIHelper.verticalSpaceMedium,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.timer_outlined, size: 25, color: AppColors.c3D3C36),
                UIHelper.horizontalSpace(6.w),
                Text(
                  'Group timer',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(
                        fontSize: 16.sp,
                        color: AppColors.c3D3C36,
                        decoration: TextDecoration.none,
                      ),
                ),
              ],
            ),
            UIHelper.verticalSpaceMediumLarge,
            Text(
              '05:00',
              style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                fontSize: 32.sp,
                color: AppColors.c3D7FD8,
                decoration: TextDecoration.none,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Set time',
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(
                        fontSize: 14.sp,
                        color: AppColors.c595C53,
                        decoration: TextDecoration.none,
                      ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Container(
                    width: 4.w,
                    height: 4.h,
                    decoration: const BoxDecoration(
                      color: AppColors.c3D7FD8,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Text(
                  '10 ',
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(
                        fontSize: 14.sp,
                        color: AppColors.c4CAF50,
                        decoration: TextDecoration.none,
                      ),
                ),
                Text(
                  'Points',
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(
                        fontSize: 14.sp,
                        color: AppColors.c595C53,
                        decoration: TextDecoration.none,
                      ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            CommonTextContainer(
              width: double.infinity,
              height: 44.h,
              name: 'Save',
              bgColor: AppColors.c4CAF50,
              onTap: () {},
            ),

            UIHelper.verticalSpace(12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CommonTextContainer(
                  width: 150.w,
                  height: 44.h,
                  name: '+ 1 minute',
                  bgColor: AppColors.c3D7FD8,
                  onTap: () {},
                ),
                UIHelper.horizontalSpace(12.w),
                CommonTextContainer(
                  width: 150.w,
                  height: 44.h,
                  name: '- 1 minute',
                  bgColor: AppColors.cD4183D,
                  onTap: () {},
                ),
              ],
            ),
           
           
            UIHelper.verticalSpaceMedium,
          
            Row(
              children: [
                UIHelper.horizontalSpace(15.w),
                Text(
                  'Time',
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(
                        color: AppColors.c595C53,
                        decoration: TextDecoration.none,
                      ),
                ),
                UIHelper.horizontalSpace(130.w),
                Text(
                  'Point',
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(
                        color: AppColors.c595C53,
                        decoration: TextDecoration.none,
                      ),
                ),
              ],
            ),

            UIHelper.verticalSpace(8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  width: 140.w,
                  height: 35.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: AppColors.cF4F6F8, width: 2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 5, left: 10),
                    child: Text(
                      '5',
                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(
                            color: AppColors.c595C53,
                            decoration: TextDecoration.none,
                          ),
                    ),
                  ),
                ),
                Container(
                  width: 140.w,
                  height: 35.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),

                    border: Border.all(color: AppColors.cF4F6F8, width: 2),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(top: 5.0, left: 10),
                    child: Text(
                      '10',

                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(
                            color: AppColors.c595C53,
                            decoration: TextDecoration.none,
                          ),
                    ),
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
