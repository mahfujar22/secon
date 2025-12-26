import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:yanivash/common/common_text_container.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/common/custom_reaction_title.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/action_button.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/adjust_value_card.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/bonus_point_card.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/deduct_button.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/groups_tools_widgets.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/value_card.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/width_value_card.dart';
import 'package:yanivash/gen/assets.gen.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import 'package:yanivash/wheels/wheel.dart';

class OngoingLessonScreen extends StatefulWidget {
  const OngoingLessonScreen({super.key});

  @override
  State<OngoingLessonScreen> createState() => _OngoingLessonScreenState();
}

class _OngoingLessonScreenState extends State<OngoingLessonScreen> {
  bool isChecked = false;
  int selectedIndex = 0;
  bool isPanelExpanded = false;
  bool isStatistic = false;
  bool isCustomizedButton = false;

  final List<Map<String, dynamic>> tabs = [
    {"title": "Values", "icon": Icons.workspace_premium},
    {"title": "Groups", "icon": Icons.group},
    {"title": "Noise", "icon": Icons.graphic_eq},
    {"title": "Students", "icon": Icons.people},
    {"title": "Timers", "icon": Icons.access_time},
    {"title": "Wheels", "icon": Icons.restart_alt},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      appBar: AppBar(
        backgroundColor: AppColors.cFFFFFF,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'History - Grade 5',
              style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                fontSize: 18.sp,
                color: AppColors.c2E3227,
              ),
            ),
            Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.h,
                  decoration: const BoxDecoration(
                    color: AppColors.c0D9488,
                    shape: BoxShape.circle,
                  ),
                ),
                UIHelper.horizontalSpace(6.w),
                Text(
                  'Active Lesson',
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(fontSize: 12.sp, color: AppColors.c595C53),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.cD4183D,
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 0,
              ),
              child: Text(
                'End of Lesson',
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.cFFFFFF,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    isPanelExpanded = !isPanelExpanded;
                  });
                },
                child: Container(
                  height: 44.h,
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.cDFE3E8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isPanelExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: AppColors.c595C53,
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Text(
                        isPanelExpanded
                            ? 'Collapse Lesson Panel'
                            : 'Show Lesson Panel',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400
                            .copyWith(
                              fontSize: 14.sp,
                              color: AppColors.c595C53,
                            ),
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Icon(
                        isPanelExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: AppColors.c595C53,
                      ),
                    ],
                  ),
                ),
              ),

              if (isPanelExpanded) _buildLessonDetailPanel(),

              UIHelper.verticalSpaceMedium,
              SizedBox(
                height: 40.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: tabs.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => selectedIndex = index),
                      child: Container(
                        margin: EdgeInsets.only(right: 8.w),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.allPrimaryColor
                              : AppColors.cF4F6F8,
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: AppColors.cF4F6F8),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              tabs[index]['icon'],
                              size: 16.sp,
                              color: isSelected
                                  ? AppColors.cFFFFFF
                                  : AppColors.c595C53,
                            ),
                            UIHelper.horizontalSpace(6.w),
                            Text(
                              tabs[index]['title'],
                              style: TextStyle(
                                color: isSelected
                                    ? AppColors.cFFFFFF
                                    : AppColors.c595C53,
                                fontSize: 13.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              UIHelper.verticalSpaceMedium,
              _buildTabContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (selectedIndex) {
      case 0:
        return _buildValuesTab();
      case 1:
        return _buildGroupsTab();
      case 2:
        return _buildNoiseTab();
      case 3:
        return _buildStudentsTab();
      case 4:
        return _buildTimersTab();
      case 5:
        return SizedBox(height: 700.h, width: double.infinity, child: Wheel());

      default:
        return _buildValuesTab();
    }
  }

  // ==================== VALUES TAB ====================
  Widget _buildValuesTab() {
    return Column(
      children: [
        Container(
          width: 335.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: AppColors.cFFFFFF,
            border: Border.all(color: AppColors.cF4F6F8, width: 2),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Eitan’s values',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 18.sp, color: AppColors.c2E3227),
                    ),
                    CustomActionButton(
                      title: 'Editing',
                      icon: Icons.edit,
                      onTap: () {
                        NavigationService.navigateTo(Routes.editEitanValue);
                      },
                    ),
                  ],
                ),
                UIHelper.verticalSpace(8.h),
                GridView.count(
                  padding: EdgeInsets.zero,
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    CommonValueCard(
                      title: 'Derech Erets',
                      backgroundColor: AppColors.cFF6900,
                      icon: Icon(
                        Icons.sentiment_satisfied,
                        color: AppColors.cFFFFFF,
                        size: 30.sp,
                      ),
                      onTap: () {},
                    ),
                    CommonValueCard(
                      title: 'Responsibility',
                      backgroundColor: AppColors.c4CAF50,
                      icon: Icon(Icons.eco, color: Colors.white, size: 30.sp),
                      onTap: () {},
                    ),
                    CommonValueCard(
                      title: 'Integrity',
                      backgroundColor: AppColors.c176EC3,
                      icon: Icon(
                        Icons.star_border,
                        color: AppColors.cFFFFFF,
                        size: 30.sp,
                      ),
                      onTap: () {},
                    ),
                    CommonValueCard(
                      title: 'Improvement',
                      backgroundColor: AppColors.cD8AF0C,
                      icon: Icon(
                        Icons.trending_up,
                        color: AppColors.cFFFFFF,
                        size: 30.sp,
                      ),
                      onTap: () {},
                    ),
                    CommonValueCard(
                      title: 'Kindness',
                      backgroundColor: AppColors.cF79300,
                      icon: Icon(
                        Icons.favorite_border,
                        color: AppColors.cFFFFFF,
                        size: 30.sp,
                      ),
                      onTap: () {},
                    ),
                    CommonValueCard(
                      title: 'Respact',
                      backgroundColor: AppColors.cA855F7,
                      icon: Icon(
                        Icons.volunteer_activism,
                        color: AppColors.cFFFFFF,
                        size: 30.sp,
                      ),
                      onTap: () {},
                    ),
                  ],
                ),

                UIHelper.verticalSpace(24.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Adjusted values',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 18.sp, color: AppColors.c2E3227),
                    ),
                    CustomActionButton(
                      title: 'Editing',
                      icon: Icons.edit,
                      onTap: () {
                        NavigationService.navigateTo(Routes.editAdjustValue);
                      },
                    ),
                  ],
                ),
                UIHelper.verticalSpaceSemiLarge,

                WideValueCard(
                  title: "Value of the Month",
                  color: AppColors.c4CAF50,
                  onTap: () {},
                ),
                WideValueCard(
                  title: "Perseverance",
                  color: AppColors.c0D9488,
                  onTap: () {},
                ),

                WideValueCard(
                  title: "Order & Cleanliness",
                  color: AppColors.c5993B7,
                  onTap: () {},
                ),

                UIHelper.verticalSpaceMedium,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Spical Button',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 18.sp, color: AppColors.c2E3227),
                    ),
                    CustomActionButton(
                      title: 'Editing',
                      icon: Icons.edit,
                      onTap: () {
                        NavigationService.navigateTo(
                          Routes.editSpicalButtonScreen,
                        );
                      },
                    ),
                  ],
                ),
                UIHelper.verticalSpaceSemiLarge,
                BonusPointsCard(
                  title: 'Bonus Points',
                  subTitle: 'Excellent lesson',
                  points: '20 points',
                  icon: Image.asset(Assets.images.trophy, width: 20),
                  gradientColors: const [AppColors.cEAB800, AppColors.cFF6900],
                  onTap: () {},
                ),
                UIHelper.verticalSpace(12.h),
                DeductButton(
                  title: 'Deduct 10 Point',
                  onTap: () => showDeductPointsDialog(context),
                ),
                UIHelper.verticalSpace(12.h),
              ],
            ),
          ),
        ),

        UIHelper.verticalSpaceMedium,
        Container(
          width: 335.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: AppColors.cFFFFFF,
            border: Border.all(color: AppColors.cF4F6F8, width: 2),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.access_time, color: AppColors.c595C53),
                    UIHelper.horizontalSpace(7.w),
                    Text(
                      'Recent Action',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 16.sp, color: AppColors.c595C53),
                    ),
                  ],
                ),
                UIHelper.verticalSpaceSmall,
                ActionHistoryCard(
                  title: 'Values Wheel - Selected: Patience',
                  subTitle: 'Nov 16, 02:15 PM',
                  points: '+2 pts',
                  onTap: () {},
                ),
                ActionHistoryCard(
                  title: 'Values Wheel - Selected: Patience',
                  subTitle: 'Nov 16, 02:15 PM',
                  points: '+2 pts',
                  onTap: () {},
                ),
                ActionHistoryCard(
                  title: 'Values Wheel - Selected: Patience',
                  subTitle: 'Nov 16, 02:15 PM',
                  points: '+2 pts',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
        UIHelper.verticalSpaceMedium,
      ],
    );
  }

  // ==================== GROUPS TAB ====================
  Widget _buildGroupsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 335.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: AppColors.cFFFFFF,
            border: Border.all(color: AppColors.cF4F6F8, width: 2),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.settings,
                      size: 25,
                      color: AppColors.allPrimaryColor,
                    ),
                    UIHelper.horizontalSpace(5.w),
                    Text(
                      'Manages Groups',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(color: AppColors.c1A1A1A),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(16.h),
                GestureDetector(
                  onTap: () {
                    NavigationService.navigateTo(Routes.previouslySetupGroups);
                  },
                  child: Container(
                    height: 63.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.c60AEE1.withOpacity(0.2),
                      border: Border.all(
                        //color: AppColors.cDFE3E8,
                        color: AppColors.cCAEDFF,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        UIHelper.horizontalSpace(8.w),
                        Container(
                          width: 44.w,
                          height: 44.h,
                          decoration: BoxDecoration(
                            color: AppColors.c1988EA,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.folder_open,
                              color: AppColors.cFFFFFF,
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(9.w),
                        Padding(
                          padding: EdgeInsets.only(top: 10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Used Saved Groups',
                                style: TextFontStyle
                                    .textFontStyleFigtreeRegular16W400
                                    .copyWith(
                                      fontSize: 14.sp,
                                      color: AppColors.c3D3C36,
                                    ),
                              ),
                              Text(
                                'Load Previous Setup',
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
                      ],
                    ),
                  ),
                ),
                UIHelper.verticalSpaceSmall,
                GestureDetector(
                  onTap: () {
                    NavigationService.navigateTo(Routes.createNewGroupScreen);
                  },
                  child: Container(
                    height: 63.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.c00A63E.withOpacity(0.1),
                      border: Border.all(color: AppColors.c00A63E, width: 1),
                    ),
                    child: Row(
                      children: [
                        UIHelper.horizontalSpace(8.w),
                        Container(
                          width: 44.w,
                          height: 44.h,
                          decoration: BoxDecoration(
                            color: AppColors.c00A63E,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.add,
                              size: 25,
                              color: AppColors.cFFFFFF,
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(9.w),
                        Padding(
                          padding: EdgeInsets.only(top: 10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Create New Groups',
                                style: TextFontStyle
                                    .textFontStyleFigtreeRegular16W400
                                    .copyWith(
                                      fontSize: 14.sp,
                                      color: AppColors.c3D3C36,
                                    ),
                              ),
                              Text(
                                'Start fresh divison',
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
                      ],
                    ),
                  ),
                ),
                UIHelper.verticalSpaceMedium,
              ],
            ),
          ),
        ),
        UIHelper.verticalSpaceMedium,
        Row(
          children: [
            Text(
              'Team turnament',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 18.sp,
                color: AppColors.c3D3C36,
              ),
            ),
            UIHelper.horizontalSpace(5.w),
            Image.asset(Assets.images.trophy, width: 18),
          ],
        ),
        Row(
          children: [
            Text(
              'Anonymous Group (3)',
              style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                fontSize: 14.sp,
                color: AppColors.c595C53,
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                NavigationService.navigateTo(Routes.settingScreen);
              },
              child: Container(
                alignment: Alignment.center,
                width: 90.w,
                height: 31.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Row(
                  children: [
                    UIHelper.horizontalSpace(5.w),
                    Icon(Icons.settings, size: 20, color: AppColors.c595C53),
                    UIHelper.horizontalSpace(5.w),
                    Text(
                      'Settings',
                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(fontSize: 14.sp, color: AppColors.c595C53),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Icon(Icons.restart_alt_sharp, color: AppColors.cD4183D),
            UIHelper.horizontalSpace(5.w),
            Text(
              'Reset',
              style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                fontSize: 14.sp,
                color: AppColors.cD4183D,
              ),
            ),
          ],
        ),
        UIHelper.verticalSpaceMedium,
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: AppColors.cFFFFFF,
            border: Border.all(color: AppColors.cF4F6F8, width: 2),
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 44.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: AppColors.c60AEE1.withOpacity(0.2),
                  border: Border.all(color: AppColors.cCAEDFF, width: 2),
                ),
                child: Row(
                  children: [
                    UIHelper.horizontalSpace(6.w),
                    Container(
                      width: 16.w,
                      height: 16.h,
                      decoration: BoxDecoration(
                        color: AppColors.c1988EA,
                        shape: BoxShape.circle,
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Text(
                      'Group 1',
                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(color: AppColors.c000000),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Icon(Icons.edit, size: 18, color: AppColors.c3D3C36),
                  ],
                ),
              ),

              Container(
                width: double.infinity,
                height: 54.h,
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 8.r, top: 10.r),
                  child: Text(
                    'Gorups Members(4)',
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400
                        .copyWith(color: AppColors.c000000),
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: AppColors.cF9FAFB,
                  border: Border.all(color: AppColors.c6A7282, width: 0.7),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S1',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 1',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S2',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 2',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceSmall,
                      Row(
                        children: [
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S3',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 3',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S4',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 4',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.cFFFFFF),
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w, top: 10.w, bottom: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          '45',
                          style: TextFontStyle.textFontStyleFigtreeMedium14W500
                              .copyWith(
                                fontSize: 32.sp,
                                color: AppColors.c3D3C36,
                              ),
                        ),
                      ),

                      Center(
                        child: Text(
                          'Points',
                          style: TextFontStyle.textFontStyleFigtreeRegular16W400
                              .copyWith(
                                fontSize: 14.sp,
                                color: AppColors.c595C53,
                              ),
                        ),
                      ),
                      UIHelper.verticalSpaceMedium,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CommonTextContainer(
                            name: '+ 10 points',
                            bgColor: AppColors.allPrimaryColor,
                            border: 1,
                            borderColor: AppColors.allPrimaryColor,
                            textStyle: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(color: AppColors.cFFFFFF),
                            height: 40.h,
                            width: 145.w,
                          ),
                          CommonTextContainer(
                            name: '+ 10 points',
                            bgColor: AppColors.cFFFFFF,
                            border: 1,
                            borderColor: AppColors.cE83A55,
                            textStyle: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(color: AppColors.cE83A55),
                            height: 40.h,
                            width: 145.w,
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceMedium,
                      Text(
                        'Eitan’s values',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(
                              fontSize: 18.sp,
                              color: AppColors.c2E3227,
                            ),
                      ),
                      UIHelper.verticalSpace(8.h),
                      GridView.count(
                        padding: EdgeInsets.zero,
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          CommonValueCard(
                            title: 'Derech Erets',
                            backgroundColor: AppColors.cFF6900,
                            icon: Icon(
                              Icons.sentiment_satisfied,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Responsibility',
                            backgroundColor: AppColors.c4CAF50,
                            icon: Icon(
                              Icons.eco,
                              color: Colors.white,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Integrity',
                            backgroundColor: AppColors.c176EC3,
                            icon: Icon(
                              Icons.star_border,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Improvement',
                            backgroundColor: AppColors.cD8AF0C,
                            icon: Icon(
                              Icons.trending_up,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Kindness',
                            backgroundColor: AppColors.cF79300,
                            icon: Icon(
                              Icons.favorite_border,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Respact',
                            backgroundColor: AppColors.cA855F7,
                            icon: Icon(
                              Icons.volunteer_activism,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceMedium,
                      Text(
                        'Adjust Values',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400
                            .copyWith(color: AppColors.c000000),
                      ),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤝', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤫', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('✨', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤝', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        UIHelper.verticalSpaceMedium,
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: AppColors.cFFFFFF,
            border: Border.all(color: AppColors.cF4F6F8, width: 2),
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 44.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: AppColors.c60AEE1.withOpacity(0.2),
                  border: Border.all(color: AppColors.cCAEDFF, width: 2),
                ),
                child: Row(
                  children: [
                    UIHelper.horizontalSpace(6.w),
                    Container(
                      width: 16.w,
                      height: 16.h,
                      decoration: BoxDecoration(
                        color: AppColors.c1988EA,
                        shape: BoxShape.circle,
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Text(
                      'Group 2',
                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(color: AppColors.c000000),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Icon(Icons.edit, size: 18, color: AppColors.c3D3C36),
                  ],
                ),
              ),

              Container(
                width: double.infinity,
                height: 54.h,
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 8.r, top: 10.r),
                  child: Text(
                    'Gorups Members(4)',
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400
                        .copyWith(color: AppColors.c000000),
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: AppColors.cF9FAFB,
                  border: Border.all(color: AppColors.c6A7282, width: 0.7),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S1',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 1',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S2',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 2',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceSmall,
                      Row(
                        children: [
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S3',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 3',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S4',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 4',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.cFFFFFF),
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w, top: 10.w, bottom: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          '45',
                          style: TextFontStyle.textFontStyleFigtreeMedium14W500
                              .copyWith(
                                fontSize: 32.sp,
                                color: AppColors.c3D3C36,
                              ),
                        ),
                      ),

                      Center(
                        child: Text(
                          'Points',
                          style: TextFontStyle.textFontStyleFigtreeRegular16W400
                              .copyWith(
                                fontSize: 14.sp,
                                color: AppColors.c595C53,
                              ),
                        ),
                      ),
                      UIHelper.verticalSpaceMedium,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CommonTextContainer(
                            name: '+ 10 points',
                            bgColor: AppColors.allPrimaryColor,
                            border: 1,
                            borderColor: AppColors.allPrimaryColor,
                            textStyle: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(color: AppColors.cFFFFFF),
                            height: 40.h,
                            width: 145.w,
                          ),
                          CommonTextContainer(
                            name: '+ 10 points',
                            bgColor: AppColors.cFFFFFF,
                            border: 1,
                            borderColor: AppColors.cE83A55,
                            textStyle: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(color: AppColors.cE83A55),
                            height: 40.h,
                            width: 145.w,
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceMedium,
                      Text(
                        'Eitan’s values',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(
                              fontSize: 18.sp,
                              color: AppColors.c2E3227,
                            ),
                      ),
                      UIHelper.verticalSpace(8.h),
                      GridView.count(
                        padding: EdgeInsets.zero,
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          CommonValueCard(
                            title: 'Derech Erets',
                            backgroundColor: AppColors.cFF6900,
                            icon: Icon(
                              Icons.sentiment_satisfied,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Responsibility',
                            backgroundColor: AppColors.c4CAF50,
                            icon: Icon(
                              Icons.eco,
                              color: Colors.white,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Integrity',
                            backgroundColor: AppColors.c176EC3,
                            icon: Icon(
                              Icons.star_border,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Improvement',
                            backgroundColor: AppColors.cD8AF0C,
                            icon: Icon(
                              Icons.trending_up,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Kindness',
                            backgroundColor: AppColors.cF79300,
                            icon: Icon(
                              Icons.favorite_border,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Respact',
                            backgroundColor: AppColors.cA855F7,
                            icon: Icon(
                              Icons.volunteer_activism,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                        ],
                      ),

                      UIHelper.verticalSpaceMedium,
                      Text(
                        'Adjust Values',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400
                            .copyWith(color: AppColors.c000000),
                      ),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤝', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤫', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('✨', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤝', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        UIHelper.verticalSpaceMedium,
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: AppColors.cFFFFFF,
            border: Border.all(color: AppColors.cF4F6F8, width: 2),
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 44.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: AppColors.c60AEE1.withOpacity(0.2),
                  border: Border.all(color: AppColors.cCAEDFF, width: 2),
                ),
                child: Row(
                  children: [
                    UIHelper.horizontalSpace(6.w),
                    Container(
                      width: 16.w,
                      height: 16.h,
                      decoration: BoxDecoration(
                        color: AppColors.c1988EA,
                        shape: BoxShape.circle,
                      ),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Text(
                      'Group 3',
                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(color: AppColors.c000000),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Icon(Icons.edit, size: 18, color: AppColors.c3D3C36),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 54.h,
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 8.r, top: 10.r),
                  child: Text(
                    'Gorups Members(4)',
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400
                        .copyWith(color: AppColors.c000000),
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: AppColors.cF9FAFB,
                  border: Border.all(color: AppColors.c6A7282, width: 0.7),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S1',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 1',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S2',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 2',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceSmall,
                      Row(
                        children: [
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S3',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 3',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          Container(
                            width: 106.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF4F6F8,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                UIHelper.horizontalSpace(5.w),
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.cA0A4B8,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'S4',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeMedium14W500
                                          .copyWith(
                                            fontSize: 10.sp,
                                            color: AppColors.cFFFFFF,
                                          ),
                                    ),
                                  ),
                                ),
                                UIHelper.horizontalSpace(5.w),
                                Text(
                                  'Student 4',
                                  style: TextFontStyle
                                      .textFontStyleFigtreeRegular16W400
                                      .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.cFFFFFF),
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w, top: 10.w, bottom: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          '45',
                          style: TextFontStyle.textFontStyleFigtreeMedium14W500
                              .copyWith(
                                fontSize: 32.sp,
                                color: AppColors.c3D3C36,
                              ),
                        ),
                      ),

                      Center(
                        child: Text(
                          'Points',
                          style: TextFontStyle.textFontStyleFigtreeRegular16W400
                              .copyWith(
                                fontSize: 14.sp,
                                color: AppColors.c595C53,
                              ),
                        ),
                      ),
                      UIHelper.verticalSpaceMedium,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CommonTextContainer(
                            name: '+ 10 points',
                            bgColor: AppColors.allPrimaryColor,
                            border: 1,
                            borderColor: AppColors.allPrimaryColor,
                            textStyle: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(color: AppColors.cFFFFFF),
                            height: 40.h,
                            width: 145.w,
                          ),
                          CommonTextContainer(
                            name: '+ 10 points',
                            bgColor: AppColors.cFFFFFF,
                            border: 1,
                            borderColor: AppColors.cE83A55,
                            textStyle: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(color: AppColors.cE83A55),
                            height: 40.h,
                            width: 145.w,
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceMedium,
                      Text(
                        'Eitan’s values',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(
                              fontSize: 18.sp,
                              color: AppColors.c2E3227,
                            ),
                      ),
                      UIHelper.verticalSpace(8.h),
                      GridView.count(
                        padding: EdgeInsets.zero,
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          CommonValueCard(
                            title: 'Derech Erets',
                            backgroundColor: AppColors.cFF6900,
                            icon: Icon(
                              Icons.sentiment_satisfied,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Responsibility',
                            backgroundColor: AppColors.c4CAF50,
                            icon: Icon(
                              Icons.eco,
                              color: Colors.white,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Integrity',
                            backgroundColor: AppColors.c176EC3,
                            icon: Icon(
                              Icons.star_border,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Improvement',
                            backgroundColor: AppColors.cD8AF0C,
                            icon: Icon(
                              Icons.trending_up,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Kindness',
                            backgroundColor: AppColors.cF79300,
                            icon: Icon(
                              Icons.favorite_border,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                          CommonValueCard(
                            title: 'Respact',
                            backgroundColor: AppColors.cA855F7,
                            icon: Icon(
                              Icons.volunteer_activism,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {},
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceMedium,
                      Text(
                        'Adjust Values',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400
                            .copyWith(color: AppColors.c000000),
                      ),
                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤝', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤫', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('✨', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                          AdjustValueCard(
                            backgroundColor: AppColors.allPrimaryColor,
                            icon: Text('🤝', textAlign: TextAlign.center),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        UIHelper.verticalSpaceMedium,
        Text(
          'Groups Tools',
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            fontSize: 16.sp,
            color: AppColors.c3D3C36,
          ),
        ),
        UIHelper.verticalSpace(12.h),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.c6A7282.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(width: 1, color: AppColors.c6A7282),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                GroupToolsWidgets(
                  gradientColors: [AppColors.cFDC700, AppColors.cFF6900],
                  icon: Icon(Icons.add, size: 25, color: AppColors.cFFFFFF),
                  title: 'Bonous for everyone! 20+',
                  border: 1,
                  textStyle: TextFontStyle.textFontStyleFigtreeBold24W600
                      .copyWith(fontSize: 14.sp, color: AppColors.cFFFFFF),
                  onTap: () {},
                ),
                UIHelper.verticalSpaceMediumLarge,
                GroupToolsWidgets(
                  gradientColors: [AppColors.cFFFFFF, AppColors.cFFFFFF],
                  icon: Icon(Icons.alarm, size: 25, color: AppColors.c1988EA),
                  title: 'Timer',
                  border: 1,
                  borderColor: AppColors.cDFE3E8,
                  textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(color: AppColors.c000000),
                  onTap: () {
                    NavigationService.navigateTo(Routes.timerSetUpDialog);
                  },
                ),
              ],
            ),
          ),
        ),

        UIHelper.verticalSpaceMediumLarge,
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: AppColors.cF9FAFB,
            border: Border.all(width: 1),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              children: [
                Text(
                  'This is your save group setup, you can delete it anytime',
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(fontSize: 14.sp, color: AppColors.c3D3C36),
                ),
                UIHelper.verticalSpace(6.h),
                Row(
                  children: [
                    Icon(Icons.delete, size: 20, color: AppColors.cD4183D),
                    UIHelper.horizontalSpace(8.w),
                    Text(
                      'Delete Everyting',
                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(
                            fontSize: 14.sp,
                            color: AppColors.cD4183D,
                            decoration: TextDecoration.underline,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        UIHelper.verticalSpaceMediumLarge,
        Column(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  isStatistic = !isStatistic;
                });
              },
              child: Container(
                height: 46.h,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cEBEBEB, width: 1),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.emoji_events_outlined,
                      size: 24.sp,
                      color: AppColors.cE73186,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Group Statistics',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 16.sp, color: AppColors.c000000),
                    ),
                    Spacer(),
                    Icon(
                      isStatistic
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      size: 28.sp,
                      color: AppColors.c595C53,
                    ),
                  ],
                ),
              ),
            ),
            if (isStatistic)
              Container(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  children: [
                    _buildStatRow('Group', '4', AppColors.c3D7FD8),
                    UIHelper.verticalSpace(8.h),
                    _buildStatRow('Students', '4', AppColors.c0D9488),
                    UIHelper.verticalSpace(8.h),
                    _buildStatRow(
                      'Average score',
                      '45 point',
                      AppColors.allPrimaryColor,
                    ),
                    UIHelper.verticalSpace(8.h),
                    _buildStatRow(
                      'Leading group',
                      '4 Group',
                      AppColors.c9333EA,
                    ),
                  ],
                ),
              ),
          ],
        ),

        UIHelper.verticalSpaceMediumLarge,

        Column(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  isCustomizedButton = !isCustomizedButton;
                });
              },
              child: Container(
                height: 46.h,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cEBEBEB, width: 1),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.emoji_events_outlined,
                      size: 24.sp,
                      color: AppColors.cE73186,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Customized Button',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 16.sp, color: AppColors.c000000),
                    ),
                    const Spacer(),
                    Icon(
                      isCustomizedButton
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      size: 28.sp,
                      color: AppColors.c595C53,
                    ),
                  ],
                ),
              ),
            ),

            if (isCustomizedButton)
              Container(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  children: [
                    _customizedButton(
                      title: 'Collaboration',
                      value: '10',
                      icon: Icons.delete,
                      iconColor: AppColors.cE83A55,
                    ),
                    UIHelper.verticalSpaceSmall,
                    _customizedButton(
                      title: 'Queit Work',
                      value: '10',
                      icon: Icons.delete,
                      iconColor: AppColors.cE83A55,
                    ),
                    UIHelper.verticalSpaceSmall,
                    _customizedButton(
                      title: 'Order and cleanliness',
                      value: '10',
                      icon: Icons.delete,
                      iconColor: AppColors.cE83A55,
                    ),
                    UIHelper.verticalSpaceSmall,
                    _customizedButton(
                      title: 'creativity',
                      value: '10',
                      icon: Icons.delete,
                      iconColor: AppColors.cE83A55,
                    ),
                    UIHelper.verticalSpaceSmall,
                    GroupToolsWidgets(
                      gradientColors: [AppColors.c4CAF50, AppColors.c4CAF50],
                      icon: Icon(Icons.add, size: 25, color: AppColors.cFFFFFF),
                      title: 'Add New a Button',
                      border: 1,
                      textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 14.sp, color: AppColors.cFFFFFF),
                      onTap: () {},
                    ),
                    UIHelper.verticalSpaceSmall,
                    Divider(color: AppColors.cDFE3E8, height: 30, thickness: 2),
                    UIHelper.verticalSpaceSmall,
                    CustomButtonTow(
                      name: 'Save Change',
                      onCallBack: () {},
                      context: context,
                    ),
                  ],
                ),
              ),
          ],
        ),
        UIHelper.verticalSpaceMedium,
        Container(
          width: 335.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: AppColors.cFFFFFF,
            border: Border.all(color: AppColors.cF4F6F8, width: 2),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.access_time, color: AppColors.c595C53),
                    UIHelper.horizontalSpace(7.w),
                    Text(
                      'Recent Action',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 16.sp, color: AppColors.c595C53),
                    ),
                  ],
                ),
                UIHelper.verticalSpaceSmall,
                ActionHistoryCard(
                  title: 'Values Wheel - Selected: Patience',
                  subTitle: 'Nov 16, 02:15 PM',
                  points: '+2 pts',
                  onTap: () {},
                ),
                ActionHistoryCard(
                  title: 'Values Wheel - Selected: Patience',
                  subTitle: 'Nov 16, 02:15 PM',
                  points: '+2 pts',
                  onTap: () {},
                ),
                ActionHistoryCard(
                  title: 'Values Wheel - Selected: Patience',
                  subTitle: 'Nov 16, 02:15 PM',
                  points: '+2 pts',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
        UIHelper.verticalSpaceMedium,
      ],
    );
  }

  // ==================== NOISE TAB ====================

  Widget _buildNoiseTab() {
    String? PermittedNoiseLevel;
    String? CurrentNoiseLevel;

    final List<String> noiseLevelTeam = [
      'Level 1 - Quiet Work',
      'Level 2 - Quiet Work',
      'Level 3 - Pair Work',
      'Level 4 - Pair Work',
      'Level 5 - Group Work',
      'Level 6 - Group Work',
      'Level 7 - Dynamic Activity',
      'Level 8 - Dynamic Activity',
      'Level 9 - High Noise',
      'Level 10 - High Noise',
    ];
    final List<String> currentNoiseLevelTeam = [
      'Level 1 - Quiet Work',
      'Level 2 - Quiet Work',
      'Level 3 - Pair Work',
      'Level 4 - Pair Work',
      'Level 5 - Group Work',
      'Level 6 - Group Work',
      'Level 7 - Dynamic Activity',
      'Level 8 - Dynamic Activity',
      'Level 9 - High Noise',
      'Level 10 - High Noise',
    ];
    return Column(
      children: [
        Container(
          width: 335.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: AppColors.cFFFFFF,
            border: Border.all(color: AppColors.cFFFFFF, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.volume_up, size: 20.sp, color: AppColors.c1988EA),
                  UIHelper.horizontalSpace(7.w),
                  Text(
                    'Noise Meter',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(color: AppColors.c3D3C36),
                  ),
                ],
              ),
              UIHelper.verticalSpace(16.h),
              Container(
                height: 110.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Permited Noise Level',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(color: AppColors.c2E3227),
                      ),
                      UIHelper.verticalSpace(8.h),
                      DropdownButtonFormField<String>(
                        value: PermittedNoiseLevel,
                        items: noiseLevelTeam.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(value),
                                if (PermittedNoiseLevel == value)
                                  Icon(
                                    Icons.check,
                                    color: AppColors.c89949D,
                                    size: 20.sp,
                                  ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            PermittedNoiseLevel = newValue;
                          });
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: AppColors.c89949D,
                              width: 1.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: AppColors.c89949D,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              UIHelper.verticalSpace(16.h),
              Container(
                height: 110.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current Noise Level',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(color: AppColors.c2E3227),
                      ),
                      UIHelper.verticalSpace(8.h),
                      DropdownButtonFormField<String>(
                        value: CurrentNoiseLevel,
                        items: currentNoiseLevelTeam.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(value),
                                if (CurrentNoiseLevel == value)
                                  Icon(
                                    Icons.check,
                                    color: AppColors.c89949D,
                                    size: 20,
                                  ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            CurrentNoiseLevel = newValue;
                          });
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: AppColors.c89949D,
                              width: 1.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: AppColors.c89949D,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(16.h),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Noise Level Scale',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(color: AppColors.c595C53),
                      ),
                      Container(
                        child: SfRadialGauge(
                          axes: <RadialAxis>[
                            RadialAxis(
                              minimum: 0,
                              maximum: 150,
                              ranges: <GaugeRange>[
                                GaugeRange(
                                  startValue: 0,
                                  endValue: 50,
                                  color: AppColors.c4CAF50,
                                ),
                                GaugeRange(
                                  startValue: 50,
                                  endValue: 100,
                                  color: AppColors.cD8AF0C,
                                ),
                                GaugeRange(
                                  startValue: 100,
                                  endValue: 150,
                                  color: AppColors.cD4183D,
                                ),
                              ],
                              pointers: <GaugePointer>[
                                NeedlePointer(value: 60),
                              ],
                              annotations: <GaugeAnnotation>[
                                GaugeAnnotation(
                                  widget: Container(
                                    child: Text(
                                      'Level 3 . Pair Wark',
                                      style: TextFontStyle
                                          .textFontStyleFigtreeRegular16W400
                                          .copyWith(
                                            fontSize: 14,
                                            color: AppColors.c1A1A1A,
                                          ),
                                    ),
                                  ),
                                  angle: 90,
                                  positionFactor: 0.5,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(16.h),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      UIHelper.verticalSpace(16.h),
                      Text(
                        '05:00',
                        style: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                            .copyWith(
                              fontSize: 40.sp,
                              color: AppColors.c3D7FD8,
                            ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Set time ',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(color: AppColors.c595C53),
                          ),
                          UIHelper.horizontalSpace(8.w),
                          Padding(
                            padding: const EdgeInsets.only(top: 6.0),
                            child: Container(
                              width: 4.w,
                              height: 4.h,
                              decoration: const BoxDecoration(
                                color: AppColors.c3D7FD8,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(6.w),
                          Text(
                            '10 ',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(color: AppColors.c4CAF50),
                          ),
                          Text(
                            'Points',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(color: AppColors.c595C53),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceMediumLarge,
                      CommonTextContainer(
                        width: double.infinity,
                        height: 44.h,
                        name: 'Save',
                        bgColor: AppColors.c4CAF50,
                      ),

                      UIHelper.verticalSpace(12.h),
                      Row(
                        children: [
                          CommonTextContainer(
                            width: 140.w,
                            height: 44.h,
                            name: '+ 1 minute',
                            bgColor: AppColors.c3D7FD8,
                          ),
                          UIHelper.horizontalSpace(12.w),
                          CommonTextContainer(
                            width: 140.w,
                            height: 44.h,
                            name: '- 1 minute',
                            bgColor: AppColors.cD4183D,
                          ),
                        ],
                      ),

                      UIHelper.verticalSpaceMedium,
                      Row(
                        children: [
                          Text(
                            'Time',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(color: AppColors.c595C53),
                          ),
                          UIHelper.horizontalSpace(125.w),

                          Text(
                            'Point',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(color: AppColors.c595C53),
                          ),
                        ],
                      ),

                      UIHelper.verticalSpace(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                '5',
                                style: TextFontStyle
                                    .textFontStyleFigtreeRegular16W400
                                    .copyWith(color: AppColors.c595C53),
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
                                '10',
                                style: TextFontStyle
                                    .textFontStyleFigtreeRegular16W400
                                    .copyWith(color: AppColors.c595C53),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              UIHelper.verticalSpace(16.h),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Noise Level Guide',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(
                              fontSize: 20.sp,
                              color: AppColors.c2E3227,
                            ),
                      ),
                      UIHelper.verticalSpaceMedium,
                      _buildGuideItem(
                        color: AppColors.c4CAF50,
                        title: 'Quiet Work',
                        levels: '(Levels 1-2)',
                      ),
                      UIHelper.verticalSpace(8.h),
                      _buildGuideItem(
                        color: AppColors.scaffoldColor,
                        title: 'Pair Work',
                        levels: '(Levels 3-4)',
                      ),
                      UIHelper.verticalSpace(8.h),
                      _buildGuideItem(
                        color: AppColors.cD8AF0C,
                        title: 'Group Work',
                        levels: '(Levels 5-6)',
                      ),
                      UIHelper.verticalSpace(8.h),
                      _buildGuideItem(
                        color: AppColors.cEFCA3A,
                        title: 'Dynamic Activity',
                        levels: '(Levels 7-8)',
                      ),
                      UIHelper.verticalSpace(8.h),
                      _buildGuideItem(
                        color: AppColors.cD4183D,
                        title: 'High Noise',
                        levels: '(Levels 9-10)',
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpace(16.h),
              Container(
                width: 335.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.only(top: 16, left: 16, right: 16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(Icons.access_time, color: AppColors.c595C53),
                          UIHelper.horizontalSpace(7.w),
                          Text(
                            'Recent Action',
                            style: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(
                                  fontSize: 16.sp,
                                  color: AppColors.c595C53,
                                ),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceSmall,
                      ActionHistoryCard(
                        title: 'Values Wheel - Selected: Patience',
                        subTitle: 'Nov 16, 02:15 PM',
                        points: '+2 pts',
                        onTap: () {},
                      ),
                      ActionHistoryCard(
                        title: 'Values Wheel - Selected: Patience',
                        subTitle: 'Nov 16, 02:15 PM',
                        points: '+2 pts',
                        onTap: () {},
                      ),
                      ActionHistoryCard(
                        title: 'Values Wheel - Selected: Patience',
                        subTitle: 'Nov 16, 02:15 PM',
                        points: '+2 pts',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
              UIHelper.verticalSpaceMedium,
            ],
          ),
        ),
      ],
    );
  }

  // ==================== STUDENTS TAB ====================
  Widget _buildStudentsTab() {
    return Center(
      child: Text(
        "Students Tab\n(লেসন এখানে যোগ করুন)",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20.sp, color: AppColors.c595C53),
      ),
    );
  }

  // ==================== STUDENTS TAB ====================

  Widget _buildTimersTab() {
    return Center(
      child: Text(
        "Timers Tab\n(লেসন এখানে যোগ করুন)",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20.sp, color: AppColors.c595C53),
      ),
    );
  }

  Tab() {
    return Center(
      child: Text(
        "Students Tab\n(লেসন এখানে যোগ করুন)",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20.sp, color: AppColors.c595C53),
      ),
    );
  }

  // ==================== WHEELS TAB ====================
  // Widget _buildWheelsTab() {
  //   return Center(
  //     child: Text(
  //       "Wheels Tab\n(লেসন এখানে যোগ করুন)",
  //       textAlign: TextAlign.center,
  //       style: TextStyle(fontSize: 20.sp, color: AppColors.c595C53),
  //     ),
  //   );
  // }

  void showDeductPointsDialog(BuildContext context) {
    bool isCheckedLocal = false;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
              contentPadding: const EdgeInsets.all(24.0),
              content: SizedBox(
                width: 320.w,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Action Required!',
                      style: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                          .copyWith(fontSize: 20.sp, color: AppColors.c2E3227),
                    ),
                    UIHelper.verticalSpace(20),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                        children: [
                          TextSpan(
                            text: 'Are you sure you want to ',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.c595C53,
                                ),
                          ),
                          TextSpan(
                            text: 'deduct 10 points',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.cD4183D,
                                ),
                          ),
                          TextSpan(
                            text: ' from the class?',
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  fontSize: 14.sp,
                                  color: AppColors.c595C53,
                                ),
                          ),
                        ],
                      ),
                    ),
                    UIHelper.verticalSpaceMedium,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 24,
                          width: 24,
                          child: Checkbox(
                            value: isCheckedLocal,
                            onChanged: (value) {
                              setStateDialog(() {
                                isCheckedLocal = value!;
                              });
                            },
                          ),
                        ),
                        UIHelper.horizontalSpace(8),
                        Text(
                          'Don’t ask me again',
                          style: TextFontStyle.textFontStyleFigtreeMedium14W500
                              .copyWith(color: AppColors.c595C53),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpaceMediumLarge,
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.cD4183D,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            onPressed: () => NavigationService.goBackCall(),
                            child: Text(
                              'Yes, Deduct Points',
                              style: TextFontStyle
                                  .textFontStyleFigtreeMedium14W500
                                  .copyWith(color: AppColors.cFFFFFF),
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(12.w),
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              side: const BorderSide(color: Colors.grey),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            onPressed: () => NavigationService.goBackCall(),
                            child: Text(
                              'No',
                              style: TextFontStyle
                                  .textFontStyleFigtreeMedium14W500
                                  .copyWith(color: AppColors.c2E3227),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLessonDetailPanel() {
    return Container(
      width: 335.w,
      margin: EdgeInsets.only(top: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.cF4F6F8, width: 2),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.access_time, color: AppColors.c2ECC71, size: 24.sp),
              UIHelper.horizontalSpace(8.w),
              Text(
                "05:25",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 20.sp,
                  color: AppColors.c2ECC71,
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              Text(
                "Lesson in Progress",
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  color: AppColors.c595C53,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.pause_circle_filled,
                color: AppColors.cDFE3E8,
                size: 32.sp,
              ),
              UIHelper.horizontalSpace(8.w),
              Icon(Icons.edit, color: AppColors.c595C53),
            ],
          ),
          UIHelper.verticalSpaceMedium,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _scoreItem("0", "Lesson\nScore", AppColors.cFF6900),
              _scoreItem("0", "Daily\nScore", AppColors.c2ECC71),
              _scoreItem("0", "Overall\nScore", AppColors.c1988EA),
            ],
          ),
          UIHelper.verticalSpaceMedium,
          Row(
            children: [
              Image.asset(Assets.images.trophy, width: 32.w),
              UIHelper.horizontalSpace(12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Mount Tabor",
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(fontSize: 16.sp, color: AppColors.c3D3C36),
                  ),
                  Text(
                    "Mount Galilee - 588 meters",
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400
                        .copyWith(fontSize: 12.sp, color: AppColors.c637381),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                "0 / 588\n0%",
                textAlign: TextAlign.right,
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 16.sp,
                  color: AppColors.c3D3C36,
                ),
              ),
            ],
          ),
          UIHelper.verticalSpaceSmall,
          LinearProgressIndicator(
            value: 0.1,
            backgroundColor: AppColors.cBAE6FD,
            color: AppColors.c2ECC71,
            minHeight: 8.h,
          ),
          UIHelper.verticalSpaceMedium,
          Row(
            children: [
              Expanded(
                child: _lessonPanelBtn(
                  "Daily reset score",
                  AppColors.cD4183D,
                  Icons.refresh,
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              Expanded(
                child: _lessonPanelBtn(
                  "Open class screen",
                  AppColors.cFF6900,
                  Icons.screen_share,
                ),
              ),
            ],
          ),
          UIHelper.verticalSpaceMedium,
          _timerTaskCard("Quiet Entry to Lesson", "03:00", "20 Points"),
          _timerTaskCard("Standing in Line", "03:00", "20 Points"),
          UIHelper.verticalSpaceMedium,
          Text(
            'Lesson Duration : 45 Minutes',
            style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
              fontSize: 14.sp,
              color: AppColors.c1A1A1A,
            ),
          ),
        ],
      ),
    );
  }

  Widget _scoreItem(String score, String label, Color color) {
    return Container(
      width: 95.w,
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.cF4F6F8),
      ),
      child: Column(
        children: [
          Text(
            score,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11.sp, color: AppColors.c595C53),
          ),
        ],
      ),
    );
  }

  Widget _lessonPanelBtn(String title, Color color, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.cFFFFFF, size: 16.sp),
          UIHelper.horizontalSpace(4.w),
          Text(
            title,
            style: TextStyle(
              color: AppColors.cFFFFFF,
              fontSize: 11.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _timerTaskCard(String title, String time, String points) {
    return GestureDetector(
      onTap: () {
        NavigationService.navigateTo(Routes.ongoingTimer);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.c176EC3,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(fontSize: 16.sp, color: AppColors.cFFFFFF),
                ),
                Text(
                  "Tap to Start Timer • $points",
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400
                      .copyWith(fontSize: 14.sp, color: AppColors.cFFFFFF),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  time,
                  style: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                      .copyWith(color: AppColors.cFFFFFF),
                ),
                UIHelper.horizontalSpace(8.w),
                Icon(Icons.edit, color: AppColors.cFFFFFF, size: 16.sp),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuideItem({
    required Color color,
    required String title,
    required String levels,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      decoration: BoxDecoration(
        color: AppColors.cF4F6F8,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            width: 20.w,
            height: 20.h,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          UIHelper.horizontalSpace(8.w),
          Text(
            title,
            style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
              fontSize: 12.sp,
              color: AppColors.c1A1A1A,
            ),
          ),
          UIHelper.horizontalSpace(8.w),
          Text(
            levels,
            style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
              fontSize: 12.sp,
              color: AppColors.c1A1A1A,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String title, String value, Color dotColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: AppColors.cF4F6F8,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            width: 12.w,
            height: 12.h,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              title,
              style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                fontSize: 14.sp,
                color: AppColors.c3D3C36,
              ),
            ),
          ),
          Text(
            value,
            style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
              fontSize: 14.sp,
              color: AppColors.c3D3C36,
            ),
          ),
        ],
      ),
    );
  }

  Widget _customizedButton({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cDFE3E8),

        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              height: 44.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: AppColors.cFFFFFF,
                border: Border.all(color: AppColors.cF0F0F0, width: 2),
              ),
              child: Text(
                title,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.c3D3C36,
                ),
              ),
            ),
          ),
          UIHelper.horizontalSpace(7.w),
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
          UIHelper.horizontalSpace(7.w),
          Container(
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(
              color: AppColors.cFFFFFF,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: AppColors.cF0F0F0, width: 1),
            ),
            child: Icon(icon, color: iconColor),
          ),
        ],
      ),
    );
  }
}
