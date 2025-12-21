/*import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/custom_tab_tabItem.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class OngoingLesson extends StatefulWidget {
  const OngoingLesson({super.key});

  @override
  State<OngoingLesson> createState() => _OngoingLessonState();
}

class _OngoingLessonState extends State<OngoingLesson> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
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
                            decoration: BoxDecoration(
                             // color: AppColors.c00C954,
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
                      // backgroundColor: AppColors.cD4183D,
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
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF374151),
                      ),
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

              ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CustomTabItem(
                    title: 'Values',
                    isActive: selectedIndex == 0,
                    onTap: () => setState(() => selectedIndex = 0),
                  ),
                  CustomTabItem(
                    title: 'Groups',
                    isActive: selectedIndex == 1,
                    onTap: () => setState(() => selectedIndex = 1),
                    activeBackgroundColor: Colors.blue,
                  ),
                  CustomTabItem(
                    title: 'Noise',
                    isActive: selectedIndex == 2,
                    onTap: () => setState(() => selectedIndex = 2),
                    activeBackgroundColor: Colors.green,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/


//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class OngoingLesson extends StatelessWidget {
//   const OngoingLesson({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF9FAFB),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         leading: const Icon(Icons.arrow_back, color: Colors.black),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//
//           children: [
//             Text(
//               'History - Grade 5',
//               style: TextStyle(
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ),
//             Row(
//               children: [
//                 const Icon(Icons.circle, size: 8, color: Colors.green),
//                 const SizedBox(width: 4),
//                 Text(
//                   'Active Lesson',
//                   style: TextStyle(fontSize: 12.sp, color: Colors.green),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         actions: [
//           Container(
//             margin: const EdgeInsets.all(8),
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               color: Colors.red,
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Text(
//               'End of Lesson',
//               style: TextStyle(color: Colors.white, fontSize: 12),
//             ),
//           )
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Show lesson panel
//             _showPanelButton(),
//
//             SizedBox(height: 16.h),
//
//             /// Tabs
//             Row(
//               children: [
//                 _tabItem('Values', true),
//                 _tabItem('Groups', false),
//                 _tabItem('Noise', false),
//               ],
//             ),
//
//             SizedBox(height: 16.h),
//
//             /// Values section
//             _sectionHeader('Eitan’s values'),
//
//             SizedBox(height: 12.h),
//
//             GridView.count(
//               crossAxisCount: 2,
//               crossAxisSpacing: 12,
//               mainAxisSpacing: 12,
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               children: [
//                 _valueCard('Derech Erets', Colors.orange),
//                 _valueCard('Responsibility', Colors.green),
//                 _valueCard('Integrity', Colors.blue),
//                 _valueCard('Improvement', Colors.amber),
//                 _valueCard('Kindness', Colors.orangeAccent),
//                 _valueCard('Respect', Colors.purple),
//               ],
//             ),
//
//             SizedBox(height: 20.h),
//
//             /// Adjusted values
//             _sectionHeader('Adjusted values'),
//
//             SizedBox(height: 12.h),
//
//             _wideValueCard('Value of the Month', Colors.green),
//             _wideValueCard('Perseverance', Colors.teal),
//             _wideValueCard('Order & Cleanliness', Colors.blueGrey),
//
//             SizedBox(height: 20.h),
//
//             /// Special buttons
//             _sectionHeader('Special button'),
//
//             SizedBox(height: 12.h),
//
//             _bonusButton(),
//             SizedBox(height: 10.h),
//             _deductButton(),
//
//             SizedBox(height: 20.h),
//
//             /// Recent actions
//             _sectionHeader('Recent actions'),
//
//             SizedBox(height: 12.h),
//
//             _recentAction('+2 pts', 'Values Wheel - Selected Patience'),
//             _recentAction('+2 pts', 'Values Wheel - Selected Patience'),
//             _recentAction('+2 pts', 'Values Wheel - Selected Patience'),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// Widgets --------------------------------------------------
//
//   Widget _showPanelButton() {
//     return Container(
//       height: 44.h,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         color: const Color(0xFFE5E7EB),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: const [
//           Icon(Icons.keyboard_arrow_down),
//           SizedBox(width: 8),
//           Text(
//             'Show Lesson Panel',
//             style: TextStyle(fontWeight: FontWeight.w500),
//           ),
//           SizedBox(width: 8),
//           Icon(Icons.keyboard_arrow_down),
//         ],
//       ),
//     );
//   }
//
//   Widget _tabItem(String title, bool isActive) {
//     return Container(
//       margin: const EdgeInsets.only(right: 8),
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: isActive ? Colors.orange : Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Text(
//         title,
//         style: TextStyle(
//           color: isActive ? Colors.white : Colors.black,
//           fontSize: 13,
//         ),
//       ),
//     );
//   }
//
//   Widget _sectionHeader(String title) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(title,
//             style: const TextStyle(
//                 fontSize: 14, fontWeight: FontWeight.w600)),
//         const Icon(Icons.edit, size: 18),
//       ],
//     );
//   }
//
//   Widget _valueCard(String title, Color color) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Icon(Icons.add_circle_outline, color: Colors.white),
//           const SizedBox(height: 8),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//                 color: Colors.white, fontWeight: FontWeight.w600),
//           ),
//           const SizedBox(height: 4),
//           const Text(
//             'Tap to add +10',
//             style: TextStyle(color: Colors.white70, fontSize: 11),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _wideValueCard(String title, Color color) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       height: 56,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Text(
//         '$title\nTap to add +10 points',
//         textAlign: TextAlign.center,
//         style: const TextStyle(color: Colors.white),
//       ),
//     );
//   }
//
//   Widget _bonusButton() {
//     return Container(
//       height: 48,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         color: Colors.orange,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: const Text(
//         'Bonus Points  +20',
//         style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
//       ),
//     );
//   }
//
//   Widget _deductButton() {
//     return Container(
//       height: 48,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: Colors.red),
//       ),
//       child: const Text(
//         'Deduct 10 Point',
//         style: TextStyle(color: Colors.red),
//       ),
//     );
//   }
//
//   Widget _recentAction(String points, String title) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title),
//           Text(
//             points,
//             style: const TextStyle(color: Colors.green),
//           ),
//         ],
//       ),
//     );
//   }
// }
