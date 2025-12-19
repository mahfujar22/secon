import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../widgets/action_button.dart';
import '../widgets/bonus_point_card.dart';
import '../widgets/custom_reaction_title.dart';
import '../widgets/deduct_button.dart';
import '../widgets/value_card.dart';

class OngoingLessonScreen extends StatefulWidget {
  const OngoingLessonScreen({super.key});

  @override
  State<OngoingLessonScreen> createState() => _OngoingLessonScreenState();
}

class _OngoingLessonScreenState extends State<OngoingLessonScreen> {
  bool isChecked = false;
  int selectedIndex = 0;
  bool isPanelExpanded = false;

  final List<Map<String, dynamic>> tabs = [
    {"title": "Values", "icon": Icons.workspace_premium},
    {"title": "Groups", "icon": Icons.group},
    {"title": "Noise", "icon": Icons.graphic_eq},
    {"title": "Settings", "icon": Icons.settings},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: Column(
            children: [
              UIHelper.verticalSpaceLarge,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'History - Grade 5',
                        style: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                            .copyWith(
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
                            style: TextFontStyle
                                .textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  fontSize: 12.sp,
                                  color: AppColors.c595C53,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cD4183D,
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 10.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'End of Lesson',
                      style: TextFontStyle.textFontStyleFigtreeMedium14W500
                          .copyWith(fontSize: 12.sp, color: AppColors.cFFFFFF),
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpaceMedium,

              // Container(
              //   height: 44.h,
              //   width: 335.w,
              //   padding: EdgeInsets.symmetric(horizontal: 16.w),
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(12.r),
              //     color: AppColors.cDFE3E8,
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       const Icon(
              //         Icons.keyboard_arrow_down,
              //         color: AppColors.c595C53,
              //       ),
              //       UIHelper.horizontalSpace(8.w),
              //       Text(
              //         'Show Lesson Panel',
              //         style: TextFontStyle.textFontStyleFigtreeRegular16W400
              //             .copyWith(fontSize: 14.sp, color: AppColors.c595C53),
              //       ),
              //       UIHelper.horizontalSpace(8.w),
              //       const Icon(
              //         Icons.keyboard_arrow_down,
              //         color: AppColors.c595C53,
              //       ),
              //     ],
              //   ),
              // ),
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
                        isPanelExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        color: AppColors.c595C53,
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Text(
                        isPanelExpanded ? 'Collapse Lesson Panel' : 'Show Lesson Panel',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.c595C53,
                        ),
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Icon(
                        isPanelExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        color: AppColors.c595C53,
                      ),
                    ],
                  ),
                ),
              ),

              if (isPanelExpanded) _buildLessonDetailPanel(),

              UIHelper.verticalSpaceMedium,
              Container(
                width: 335.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cFFFFFF,
                  border: BoxBorder.all(color: AppColors.cF4F6F8, width: 2),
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
                            style: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(
                                  fontSize: 18.sp,
                                  color: AppColors.c2E3227,
                                ),
                          ),
                          CustomActionButton(
                            title: 'Editing',
                            icon: Icons.edit,
                            onTap: () {
                              NavigationService.navigateTo(
                                Routes.editEitanValue,
                              );
                            },
                          ),
                        ],
                      ),
                      GridView.count(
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
                            backgroundColor: AppColors.cF79300,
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
                            style: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(
                                  fontSize: 18.sp,
                                  color: AppColors.c2E3227,
                                ),
                          ),
                          CustomActionButton(
                            title: 'Editing',
                            icon: Icons.edit,
                            onTap: () {
                              NavigationService.navigateTo(
                                Routes.editAdjustValue,
                              );
                            },
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceSemiLarge,
                      _wideValueCard('Value of the Month', AppColors.c4CAF50),
                      _wideValueCard('Perseverance', AppColors.c0D9488),
                      _wideValueCard('Order & Cleanliness', AppColors.c5993B7),
                      UIHelper.verticalSpaceMedium,

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Spical Button',
                            style: TextFontStyle
                                .textFontStyleFigtreeMedium14W500
                                .copyWith(
                                  fontSize: 18.sp,
                                  color: AppColors.c2E3227,
                                ),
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
                        icon: Image.asset(Assets.images.trophy),
                        gradientColors: const [
                          AppColors.cEAB800,
                          AppColors.cFF6900,
                        ],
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
                  border: BoxBorder.all(color: AppColors.cF4F6F8, width: 2),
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _wideValueCard(String title, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      height: 66.h,
      width: 303.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        '$title\nTap to add +10 points',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  void showDeductPointsDialog(BuildContext context) {
    bool isChecked = false;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return LayoutBuilder(
          builder: (context, constraints) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
              contentPadding: const EdgeInsets.all(24.0),
              content: Container(
                width: constraints.maxWidth > 600
                    ? 400
                    : constraints.maxWidth * 0.8,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Action Required!',
                      style: TextFontStyle.textFontStyleFigtreeSamiBold16W600
                          .copyWith(fontSize: 20.sp, color: AppColors.c2E3227),
                    ),
                    const SizedBox(height: 20),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: TextStyle(fontSize: 16, color: Colors.black87),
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
                            value: isChecked,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                            onChanged: (value) {
                              setState(() {
                                isChecked = value!;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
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
                              foregroundColor: AppColors.cFFFFFF,
                              padding: EdgeInsets.symmetric(vertical: 12),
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
                              padding: EdgeInsets.symmetric(vertical: 12),
                              side: BorderSide(color: Colors.grey),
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



     
  // --- Image Component: Lesson Detail Panel ---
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
          // Timer & Lesson Progress
          Row(
            children: [
              Icon(Icons.access_time, color: AppColors.c2ECC71, size: 24.sp),
              UIHelper.horizontalSpace(8.w),
              Text("05:25", style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 20.sp,
                color: AppColors.c2ECC71,
              )),
              UIHelper.horizontalSpace(8.w),
              Text("Lesson in Progress", style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                color: AppColors.c595C53,
              )),
              Spacer(),
              Icon(Icons.pause_circle_filled, color: AppColors.cDFE3E8, size: 32.sp),
              UIHelper.horizontalSpace(8.w),
              Icon(Icons.edit, color: AppColors.c595C53, size: 20.sp),
            ],
          ),
          UIHelper.verticalSpaceMedium,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _scoreItem("0", "Lesson\nScore", AppColors.cFF6900),
              _scoreItem("0", "Daily\nScore", AppColors.c2ECC71,),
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
                  Text("Mount Tabor", 
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.c3D3C36,
                  ),
                  ),
                  Text("Mount Galilee - 588 meters", 
                  style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                    fontSize: 12.sp,
                    color: AppColors.c637381,
                  ),
                  ),
                ],
              ),
              Spacer(),
              Text("0 / 588\n0%", textAlign: TextAlign.right,
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.c3D3C36,
                  ),),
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
              Expanded(child: _lessonPanelBtn("Daily reset score", AppColors.cD4183D, Icons.refresh)),
              UIHelper.horizontalSpace(8.w),
              Expanded(child: _lessonPanelBtn("Open class screen", AppColors.cFF6900, Icons.screen_share)),
            ],
          ),
          UIHelper.verticalSpaceMedium,
          _timerTaskCard("Quiet Entry to Lesson", "03:00", "20 Points"),
          _timerTaskCard("Standing in Line", "03:00", "20 Points"),
          UIHelper.verticalSpaceMedium,
            Text('Lesson Duration : 45 Minutes',style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
            fontSize: 14.sp,
            color: AppColors.c1A1A1A,
          ),),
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
          Text(score, style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: color)),
          Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 11.sp, color: AppColors.c595C53)),
        ],
      ),
    );
  }

  Widget _lessonPanelBtn(String title, Color color, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10.r)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.cFFFFFF, size: 16.sp),
          UIHelper.horizontalSpace(4.w),
          Text(title, style: TextStyle(color: AppColors.cFFFFFF, fontSize: 11.sp, fontWeight: FontWeight.bold)),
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
          color:  AppColors.c176EC3,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 16.sp,
                  color: AppColors.cFFFFFF,
                )),
                Text("Tap to Start Timer • $points", style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.cFFFFFF,
                ),),
              ],
            ),
            Row(
              children: [
                Text(time, 
                style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                  color: AppColors.cFFFFFF,
                ),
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











}

























// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:yanivash/helpers/all_routes.dart';
// import 'package:yanivash/helpers/navigation_service.dart';
// import 'package:yanivash/helpers/ui_helpers.dart';
// import '../../../constants/text_font_style.dart';
// import '../../../gen/assets.gen.dart';
// import '../../../gen/colors.gen.dart';
// import '../widgets/action_button.dart';
// import '../widgets/bonus_point_card.dart';
// import '../widgets/custom_reaction_title.dart';
// import '../widgets/deduct_button.dart';
// import '../widgets/value_card.dart';

// class OngoingLessonScreen extends StatefulWidget {
//   const OngoingLessonScreen({super.key});

//   @override
//   State<OngoingLessonScreen> createState() => _OngoingLessonScreenState();
// }

// class _OngoingLessonScreenState extends State<OngoingLessonScreen> {
//   bool isChecked = false;
//   int selectedIndex = 0;
//   bool isPanelExpanded = false; // Panel control korar jonno logic

//   final List<Map<String, dynamic>> tabs = [
//     {"title": "Values", "icon": Icons.workspace_premium},
//     {"title": "Groups", "icon": Icons.group},
//     {"title": "Noise", "icon": Icons.graphic_eq},
//     {"title": "Settings", "icon": Icons.settings},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.cFFFFFF,
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
//           child: Column(
//             children: [
//               UIHelper.verticalSpaceLarge,

//               // Header Section
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'History - Grade 5',
//                         style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
//                           fontSize: 18.sp,
//                           color: AppColors.c2E3227,
//                         ),
//                       ),
//                       Row(
//                         children: [
//                           Container(
//                             width: 8.w,
//                             height: 8.h,
//                             decoration: const BoxDecoration(
//                               color: AppColors.c0D9488,
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                           UIHelper.horizontalSpace(6.w),
//                           Text(
//                             'Active Lesson',
//                             style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
//                               fontSize: 12.sp,
//                               color: AppColors.c595C53,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColors.cD4183D,
//                       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
//                       elevation: 0,
//                     ),
//                     child: Text(
//                       'End of Lesson',
//                       style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
//                         fontSize: 12.sp,
//                         color: AppColors.cFFFFFF,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               UIHelper.verticalSpaceMedium,

//               // Expandable Lesson Panel Header
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     isPanelExpanded = !isPanelExpanded;
//                   });
//                 },
//                 child: Container(
//                   height: 44.h,
//                   width: double.infinity,
//                   padding: EdgeInsets.symmetric(horizontal: 16.w),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12.r),
//                     color: AppColors.cDFE3E8,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         isPanelExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
//                         color: AppColors.c595C53,
//                       ),
//                       UIHelper.horizontalSpace(8.w),
//                       Text(
//                         isPanelExpanded ? 'Collapse Lesson Panel' : 'Show Lesson Panel',
//                         style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
//                           fontSize: 14.sp,
//                           color: AppColors.c595C53,
//                         ),
//                       ),
//                       UIHelper.horizontalSpace(8.w),
//                       Icon(
//                         isPanelExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
//                         color: AppColors.c595C53,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               // Animated Lesson Panel Content (Based on Image UI)
//               if (isPanelExpanded) _buildLessonDetailPanel(),

//               UIHelper.verticalSpaceMedium,

//               // Tabs Section
//               SizedBox(
//                 height: 40.h,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: tabs.length,
//                   itemBuilder: (context, index) {
//                     final isSelected = selectedIndex == index;
//                     return GestureDetector(
//                       onTap: () => setState(() => selectedIndex = index),
//                       child: Container(
//                         margin: EdgeInsets.only(right: 8.w),
//                         padding: EdgeInsets.symmetric(horizontal: 16.w),
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(
//                           color: isSelected ? AppColors.allPrimaryColor : AppColors.cF4F6F8,
//                           borderRadius: BorderRadius.circular(8.r),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(
//                               tabs[index]["icon"],
//                               size: 16,
//                               color: isSelected ? AppColors.cFFFFFF : AppColors.c595C53,
//                             ),
//                             UIHelper.horizontalSpace(6.w),
//                             Text(
//                               tabs[index]["title"],
//                               style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
//                                 color: isSelected ? AppColors.cFFFFFF : AppColors.c595C53,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               UIHelper.verticalSpaceMedium,

//               // Main Values Content Card
//               Container(
//                 width: 335.w,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12.r),
//                   color: AppColors.cFFFFFF,
//                   border: Border.all(color: AppColors.cF4F6F8, width: 2),
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(16.w),
//                   child: Column(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             'Eitan’s values',
//                             style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
//                               fontSize: 18.sp,
//                               color: AppColors.c2E3227,
//                             ),
//                           ),
//                           CustomActionButton(
//                             title: 'Editing',
//                             icon: Icons.edit,
//                             onTap: () => NavigationService.navigateTo(Routes.editEitanValue),
//                           ),
//                         ],
//                       ),
//                       UIHelper.verticalSpaceSmall,
//                       GridView.count(
//                         crossAxisCount: 2,
//                         crossAxisSpacing: 12,
//                         mainAxisSpacing: 12,
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         children: [
//                           CommonValueCard(
//                             title: 'Derech Erets',
//                             backgroundColor: AppColors.cFF6900,
//                             icon: Icon(Icons.sentiment_satisfied, color: AppColors.cFFFFFF, size: 30.sp),
//                             onTap: () {},
//                           ),
//                           CommonValueCard(
//                             title: 'Responsibility',
//                             backgroundColor: AppColors.c4CAF50,
//                             icon: Icon(Icons.eco, color: Colors.white, size: 30.sp),
//                             onTap: () {},
//                           ),
//                           // Add other cards as needed...
//                         ],
//                       ),
//                       UIHelper.verticalSpace(24.h),
//                       DeductButton(
//                         title: 'Deduct 10 Point',
//                         onTap: () => showDeductPointsDialog(context),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // --- Image Component: Lesson Detail Panel ---
//   Widget _buildLessonDetailPanel() {
//     return Container(
//       width: 335.w,
//       margin: EdgeInsets.only(top: 12.h),
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         color: AppColors.cFFFFFF,
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(color: AppColors.cF4F6F8, width: 2),
//       ),
//       child: Column(
//         children: [
//           // Timer & Lesson Progress
//           Row(
//             children: [
//               Icon(Icons.access_time, color: Color(0xFF10B981), size: 24.sp),
//               UIHelper.horizontalSpace(8.w),
//               Text("05:25", style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: Color(0xFF10B981))),
//               UIHelper.horizontalSpace(8.w),
//               Text("Lesson in Progress", style: TextStyle(fontSize: 12.sp, color: AppColors.c595C53)),
//               Spacer(),
//               Icon(Icons.pause_circle_filled, color: AppColors.cDFE3E8, size: 32.sp),
//               UIHelper.horizontalSpace(8.w),
//               Icon(Icons.edit, color: AppColors.c595C53, size: 20.sp),
//             ],
//           ),
//           UIHelper.verticalSpaceMedium,

//           // Score Cards (Row)
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               _scoreItem("0", "Lesson\nScore", AppColors.cFF6900),
//               _scoreItem("0", "Daily\nScore", Color(0xFF10B981)),
//               _scoreItem("0", "Overall\nScore", Color(0xFF2563EB)),
//             ],
//           ),
//           UIHelper.verticalSpaceMedium,

//           // Progress & Mount Tabor Section
//           Row(
//             children: [
//               Image.asset(Assets.images.trophy, width: 32.w), // Replace with plant icon if available
//               UIHelper.horizontalSpace(12.w),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Mount Tabor", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
//                   Text("Mount Galilee - 588 meters", style: TextStyle(fontSize: 11.sp, color: Colors.grey)),
//                 ],
//               ),
//               Spacer(),
//               Text("0 / 588\n0%", textAlign: TextAlign.right, style: TextStyle(fontSize: 14.sp)),
//             ],
//           ),
//           UIHelper.verticalSpaceSmall,
//           LinearProgressIndicator(
//             value: 0.1,
//             backgroundColor: Color(0xFFE5E7EB),
//             color: Color(0xFF10B981),
//             minHeight: 8.h,
//           ),
//           UIHelper.verticalSpaceMedium,

//           // Action Buttons
//           Row(
//             children: [
//               Expanded(child: _lessonPanelBtn("Daily reset score", AppColors.cD4183D, Icons.refresh)),
//               UIHelper.horizontalSpace(8.w),
//               Expanded(child: _lessonPanelBtn("Open class screen", Color(0xFFF59E0B), Icons.screen_share)),
//             ],
//           ),
//           UIHelper.verticalSpaceMedium,

//           // Timer Tasks
//           _timerTaskCard("Quiet Entry to Lesson", "03:00", "20 Points"),
//           _timerTaskCard("Standing in Line", "03:00", "20 Points"),
//         ],
//       ),
//     );
//   }

//   // Helper Widgets for the Panel
//   Widget _scoreItem(String score, String label, Color color) {
//     return Container(
//       width: 95.w,
//       padding: EdgeInsets.symmetric(vertical: 12.h),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: AppColors.cF4F6F8),
//       ),
//       child: Column(
//         children: [
//           Text(score, style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: color)),
//           Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 11.sp, color: AppColors.c595C53)),
//         ],
//       ),
//     );
//   }

//   Widget _lessonPanelBtn(String title, Color color, IconData icon) {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 10.h),
//       decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10.r)),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: Colors.white, size: 16.sp),
//           UIHelper.horizontalSpace(4.w),
//           Text(title, style: TextStyle(color: Colors.white, fontSize: 11.sp, fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }

//   Widget _timerTaskCard(String title, String time, String points) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 8.h),
//       padding: EdgeInsets.all(12.w),
//       decoration: BoxDecoration(
//         color: Color(0xFF3B82F6),
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14.sp)),
//               Text("Tap to Start Timer • $points", style: TextStyle(color: Colors.white70, fontSize: 11.sp)),
//             ],
//           ),
//           Row(
//             children: [
//               Text(time, style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.bold)),
//               UIHelper.horizontalSpace(8.w),
//               Icon(Icons.edit, color: Colors.white, size: 16.sp),
//             ],
//           )
//         ],
//       ),
//     );
//   }

//   // --- Dialog Section ---
//   void showDeductPointsDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return StatefulBuilder(builder: (context, setDialogState) {
//           return AlertDialog(
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text('Action Required!', style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(fontSize: 20.sp)),
//                 UIHelper.verticalSpaceMedium,
//                 RichText(
//                   textAlign: TextAlign.center,
//                   text: TextSpan(
//                     style: TextStyle(fontSize: 14.sp, color: AppColors.c595C53),
//                     children: [
//                       TextSpan(text: 'Are you sure you want to '),
//                       TextSpan(text: 'deduct 10 points', style: TextStyle(color: AppColors.cD4183D, fontWeight: FontWeight.bold)),
//                       TextSpan(text: ' from the class?'),
//                     ],
//                   ),
//                 ),
//                 UIHelper.verticalSpaceMedium,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Checkbox(
//                       value: isChecked,
//                       onChanged: (val) => setDialogState(() => isChecked = val!),
//                     ),
//                     Text('Don’t ask me again', style: TextStyle(fontSize: 12.sp)),
//                   ],
//                 ),
//                 UIHelper.verticalSpaceMedium,
//                 Row(
//                   children: [
//                     Expanded(
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(backgroundColor: AppColors.cD4183D),
//                         onPressed: () => Navigator.pop(context),
//                         child: Text("Yes, Deduct", style: TextStyle(color: Colors.white)),
//                       ),
//                     ),
//                     UIHelper.horizontalSpaceSmall,
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () => Navigator.pop(context),
//                         child: Text("No"),
//                       ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           );
//         });
//       },
//     );
//   }
// }