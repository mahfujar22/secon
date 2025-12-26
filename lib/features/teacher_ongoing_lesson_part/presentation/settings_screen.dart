import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/common_text_container.dart';
import 'package:yanivash/common/custom_text_field_one.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../constants/text_font_style.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _groupOneTEController = TextEditingController();
  final TextEditingController _groupTwoTEController = TextEditingController();
  final TextEditingController _groupThreeTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      appBar: AppBar(
        leading: Icon(Icons.settings, size: 20, color: AppColors.c595C53),
        title: Text(
          'Settings',
          style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
            fontSize: 14.sp,
            color: AppColors.c595C53,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.lightbulb_outline,
                      size: 25,
                      color: AppColors.c595C53,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'The name are saved automatically. Click on the group name in the main interface for quick editing',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(
                            color: AppColors.c595C53,
                            fontSize: 14.sp,
                            height: 1.4,
                          ),
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpaceSmall,
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.cEBEBEB, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Project Title Name',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(
                              color: AppColors.c3D3C36,
                              fontSize: 16.sp,
                            ),
                      ),
                      UIHelper.verticalSpace(6.h),
                      CommonTextField(
                        controller: _nameTEController,
                        hintText: 'e,g, Project Teams',
                      ),
                    ],
                  ),
                ),
              ),

              UIHelper.verticalSpaceSmall,
              Text(
                'Main buttons',
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 16.sp,
                  color: AppColors.c3D3C36,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Eitan's values",
                subTitle: "Eitan's entry",
                value: '10',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Adjusted values",
                subTitle: "Eitan's entry",
                value: '10',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Standard addition",
                subTitle: "Eitan's entry",
                value: '10',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Bonus for everyone",
                subTitle: "Eitan's entry",
                value: '20',
              ),

              UIHelper.verticalSpaceSmall,
              Text(
                "Eitan's values",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 16.sp,
                  color: AppColors.c3D3C36,
                ),
              ),

              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Derech Erets",
                subTitle: "Eitan's entry",
                value: '10',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Responsibility",
                subTitle: "Eitan's entry",
                value: '10',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Integrity",
                subTitle: "Eitan's entry",
                value: '10',
              ),

              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Improvedment",
                subTitle: "Eitan's entry",
                value: '5',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "kindness",
                subTitle: "Eitan's entry",
                value: '5',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeMainButton(
                title: "Respect",
                subTitle: "Eitan's entry",
                value: '5',
              ),
              UIHelper.verticalSpaceSmall,
              Text(
                "Adjusted values",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 16.sp,
                  color: AppColors.c3D3C36,
                ),
              ),
              UIHelper.verticalSpaceSmall,
              _customizeAdjustedValue(
                icon: Text('🤝'),
                title: "Collaboration",
                subTitle: "Eitan's entry",
                value: '10',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeAdjustedValue(
                icon: Text('🤫'),
                title: "Quiet Work",
                subTitle: "Eitan's entry",
                value: '10',
              ),

              UIHelper.verticalSpaceSmall,
              _customizeAdjustedValue(
                icon: Text('✨'),
                title: "Order and cleanliness",
                subTitle: "Eitan's entry",
                value: '10',
              ),
              UIHelper.verticalSpaceSmall,
              _customizeAdjustedValue(
                icon: Text('💫'),
                title: "creativity",
                subTitle: "Eitan's entry",
                value: '5',
              ),
              UIHelper.verticalSpaceSmall,
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.cEBEBEB, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Timer Settings',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(
                              color: AppColors.c3D3C36,
                              fontSize: 18.sp,
                            ),
                      ),
                      UIHelper.verticalSpace(12.h),
                      Row(
                        children: [
                          UIHelper.horizontalSpace(10.w),
                          Text(
                            'Minute Timer:',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.c3D3C36,
                                  decoration: TextDecoration.none,
                                ),
                          ),
                          UIHelper.horizontalSpace(65.w),
                          Text(
                            'Starting Point',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.c3D3C36,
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
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 5, left: 10),
                              child: Text(
                                '20',
                                style: TextFontStyle
                                    .textFontStyleFigtreeRegular16W400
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

                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(top: 5.0, left: 10),
                              child: Text(
                                '5',

                                style: TextFontStyle
                                    .textFontStyleFigtreeRegular16W400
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
              ),
              UIHelper.verticalSpaceSmall,
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.cEBEBEB, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Group names',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(
                              color: AppColors.c3D3C36,
                              fontSize: 18.sp,
                            ),
                      ),
                      UIHelper.verticalSpace(17.h),
                      Text(
                        "Name",
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                      ),
                      UIHelper.verticalSpaceSmall,
                      CommonTextField(
                        controller: _groupOneTEController,
                        hintText: 'Group 1',
                      ),
                      UIHelper.verticalSpace(17.h),
                          Text(
                        "Name",
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                      ),
                      UIHelper.verticalSpaceSmall,
                      CommonTextField(
                        controller: _groupTwoTEController,
                        hintText: 'Group 2',
                      ),
                      UIHelper.verticalSpace(17.h),
                          Text(
                        "Name",
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                      ),
                      UIHelper.verticalSpaceSmall,
                      CommonTextField(
                        controller: _groupThreeTEController,
                        hintText: 'Group 3',
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpaceSmall,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CommonTextContainer(
                    width: 160.w,
                    height: 44.h,
                    name: 'Cancle',
                    textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(color: AppColors.c000000),
                    bgColor: AppColors.cFFFFFF,
                    borderColor: AppColors.cEBEBEB,
                    border: 2,
                    onTap: () {},
                  ),
                  UIHelper.horizontalSpace(12.w),
                  CommonTextContainer(
                    width: 160.w,
                    height: 44.h,
                    name: 'Save change',
                    textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(color: AppColors.cFFFFFF),
                    bgColor: AppColors.allPrimaryColor,
                    onTap: () {},
                  ),
                ],
              ),
              UIHelper.verticalSpaceSmall,
            ],
          ),
        ),
      ),
    );
  }

  Widget _customizeMainButton({
    required String title,
    required String value,
    required String subTitle,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cDFE3E8),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.c3D3C36,
                ),
              ),

              Text(
                subTitle,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.c919191,
                ),
              ),
            ],
          ),
          Spacer(),
          Container(
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: AppColors.cFFFFFF,
              border: Border.all(color: AppColors.cF0F0F0, width: 2),
            ),
            child: Center(
              child: Text(
                value,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.c595C53,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _customizeAdjustedValue({
    required String title,
    required String value,
    required Widget icon,
    required String subTitle,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cDFE3E8),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  icon,
                  UIHelper.horizontalSpace(6.w),
                  Text(
                    title,
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400
                        .copyWith(fontSize: 14.sp, color: AppColors.c3D3C36),
                  ),
                ],
              ),

              Text(
                subTitle,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.c919191,
                ),
              ),
            ],
          ),
          Spacer(),
          Container(
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: AppColors.cFFFFFF,
              border: Border.all(color: AppColors.cF0F0F0, width: 2),
            ),
            child: Center(
              child: Text(
                value,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.c595C53,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


@override
  void dispose() {
    _nameTEController.dispose();
    _groupOneTEController.dispose();
    _groupTwoTEController.dispose();
    _groupThreeTEController.dispose();
    super.dispose();
  }



}
