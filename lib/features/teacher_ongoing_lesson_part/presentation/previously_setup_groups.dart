import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/gen/assets.gen.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class PreviouslySetupGroups extends StatefulWidget {
  const PreviouslySetupGroups({super.key});

  @override
  State<PreviouslySetupGroups> createState() => _PreviouslySetupGroupsState();
}

class _PreviouslySetupGroupsState extends State<PreviouslySetupGroups> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            NavigationService.goBack;
          },
          icon: Icon(
            Icons.arrow_back,
            size: 25,
            color: AppColors.allPrimaryColor,
          ),
        ),
        title: Text(
          'Back',
          style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
            fontSize: 14.sp,
            color: AppColors.allPrimaryColor,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColors.cFFFFFF,
                border: Border.all(color: AppColors.cFFFFFF, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Previously Save Group',
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400
                        .copyWith(fontSize: 16.sp, color: AppColors.c3D3C36),
                  ),
                  UIHelper.verticalSpaceSmall,
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.cFFFFFF,
                      border: Border.all(color: AppColors.cF4F6F8, width: 2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.r),
                              child: Column(
                                children: [
                                  Text(
                                    'Team Tournament',
                                    style: TextFontStyle
                                        .textFontStyleFigtreeRegular16W400
                                        .copyWith(
                                          fontSize: 14.sp,
                                          color: AppColors.c3D3C36,
                                        ),
                                  ),
                                  Text(
                                    'Anonymous Group (3)',
                                    style: TextFontStyle
                                        .textFontStyleFigtreeRegular16W400
                                        .copyWith(
                                          fontSize: 12.sp,
                                          color: AppColors.c3D3C36,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            UIHelper.horizontalSpace(5.w),
                            Image.asset(Assets.images.trophy, width: 32),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.delete,
                                color: AppColors.cD4183D,
                              ),
                            ),
                          ],
                        ),
                        UIHelper.verticalSpaceSmall,
                        Padding(
                          padding: EdgeInsets.all(12.r),
                          child: CustomButtonTow(
                            name: 'Open',
                            onCallBack: () {},
                            context: context,
                          ),
                        ),
                        UIHelper.verticalSpace(12.h),
                      ],
                    ),
                  ),
                

                   Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.cFFFFFF,
                      border: Border.all(color: AppColors.cF4F6F8, width: 2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.r),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Math Challenge',
                                    style: TextFontStyle
                                        .textFontStyleFigtreeRegular16W400
                                        .copyWith(
                                          fontSize: 14.sp,
                                          color: AppColors.c3D3C36,
                                        ),
                                  ),
                                  UIHelper.verticalSpace(8.h),
                                  Text(
                                    'Rounded distribution (3)',
                                    style: TextFontStyle
                                        .textFontStyleFigtreeRegular16W400
                                        .copyWith(
                                          fontSize: 12.sp,
                                          color: AppColors.c3D3C36,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.delete,
                                color: AppColors.cD4183D,
                              ),
                            ),
                          ],
                        ),
                        UIHelper.verticalSpaceSmall,
                        Padding(
                          padding: EdgeInsets.all(12.r),
                          child: CustomButtonTow(
                            name: 'Open',
                            onCallBack: () {},
                            context: context,
                          ),
                        ),
                        UIHelper.verticalSpace(12.h),
                      ],
                    ),
                  ),
                
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
