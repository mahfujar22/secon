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
  int selectedIndex = 0;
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
              Container(
                height: 44.h,
                width: 335.w,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.cDFE3E8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.c595C53,
                    ),
                    UIHelper.horizontalSpace(8.w),
                    Text(
                      'Show Lesson Panel',
                      style: TextFontStyle.textFontStyleFigtreeRegular16W400
                          .copyWith(fontSize: 14.sp, color: AppColors.c595C53),
                    ),
                    UIHelper.horizontalSpace(8.w),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.c595C53,
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpaceMedium,
              SizedBox(
                height: 40.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: tabs.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 8.w),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.allPrimaryColor
                              : AppColors.cF4F6F8,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              tabs[index]["icon"],
                              size: 16,
                              color: isSelected
                                  ? AppColors.cFFFFFF
                                  : AppColors.c595C53,
                            ),
                            UIHelper.horizontalSpace(6.w),
                            Text(
                              tabs[index]["title"],
                              style: TextFontStyle
                                  .textFontStyleFigtreeMedium14W500
                                  .copyWith(
                                    color: isSelected
                                        ? AppColors.cFFFFFF
                                        : AppColors.c595C53,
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
                              NavigationService.navigateTo(Routes.editEitanValue);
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
                            onTap: () {
                              print("Points Added");
                            },
                          ),
                          CommonValueCard(
                            title: 'Responsibility',
                            backgroundColor: AppColors.c4CAF50,
                            icon: Icon(
                              Icons.eco,
                              color: Colors.white,
                              size: 30.sp,
                            ),
                            onTap: () {
                              print("Points Added");
                            },
                          ),
                          CommonValueCard(
                            title: 'Integrity',
                             backgroundColor: AppColors.c176EC3,
                           // backgroundColor: Colors.blue,
                            icon: Icon(
                              Icons.star_border,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {
                              print("Points Added");
                            },
                          ),
                          CommonValueCard(
                            title: 'Improvement',
                            backgroundColor: AppColors.cF79300,
                            //backgroundColor: Colors.amber,
                            icon: Icon(
                              Icons.trending_up,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {
                              print("Points Added");
                            },
                          ),
                          CommonValueCard(
                            title: 'Kindness',
                            //backgroundColor: AppColors. cF79300,
                            backgroundColor: Colors.orange,
                            icon: Icon(
                              Icons.favorite_border,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {
                              print("Points Added");
                            },
                          ),
                          CommonValueCard(
                            title: 'Respact',
                            //backgroundColor: AppColors. cA855F7,
                            backgroundColor: Colors.purple,
                            icon: Icon(
                              Icons.volunteer_activism,
                              color: AppColors.cFFFFFF,
                              size: 30.sp,
                            ),
                            onTap: () {
                              print("Points Added");
                            },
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
                              NavigationService.navigateTo(Routes.editAdjustValue);
                            },
                          ),
                        ],
                      ),
                      UIHelper.verticalSpaceSemiLarge,
                      _wideValueCard('Value of the Month', Colors.green),
                      _wideValueCard('Perseverance', AppColors.c0D9488),
                      _wideValueCard('Order & Cleanliness', Colors.blueGrey),

                      // _wideValueCard('Order & Cleanliness', AppColors.c5993B7),
                      UIHelper.verticalSpace(24.h),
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
                            onTap: () {},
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
                          // Color(0xFFEAB111),
                          // Color(0xFFFD7E14),
                          AppColors.cEAB800,
                          AppColors.cFF6900,
                        ],
                        onTap: () {},
                      ),
                      UIHelper.verticalSpace(12.h),
                      DeductButton(title: 'Deduct 10 Point', onTap: () {}),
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
}
