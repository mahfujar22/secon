// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../constants/text_font_style.dart';
// import '../../../gen/assets.gen.dart';
// import '../../../gen/colors.gen.dart';
// import '../../../helpers/ui_helpers.dart';

// class SubscriptionScreen extends StatelessWidget {
//   const SubscriptionScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Column(children: [topItem(), const Spacer(), bottomItem()]),
//             Positioned(
//               top: 0.2.sh,
//               left: 16.w,
//               right: 16.w,
//               child: middleContant(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget topItem() {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 50.h),
//       color: AppColors.c6AB4A7,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Let's get started",
//             style: TextFontStyle.textStyle20cFFFFFFQuicksand600,
//           ),
//           Text(
//             "How your free trail works",
//             style: TextFontStyle.textStyle36cFFFFFFQuicksand700,
//           ),
//           UIHelper.verticalSpace(100.h),
//         ],
//       ),
//     );
//   }

//   Widget middleContant() {
//     return Container(
//       height: 300.h,
//       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
//       width: 1.sw,
//       clipBehavior: Clip.hardEdge,
//       decoration: BoxDecoration(
//         color: AppColors.cFFFFFF,
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.c385B66.withValues(alpha: 0.1),
//             blurRadius: 10.r,
//             offset: Offset(0, 2.h),
//           ),
//           BoxShadow(
//             color: AppColors.c385B66.withValues(alpha: 0.1),
//             blurRadius: 10.r,
//             offset: Offset(0, 2.h),
//           ),
//         ],
//         borderRadius: BorderRadius.circular(20.r),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 25.w,
//             padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 0.h),
//             decoration: BoxDecoration(
//               color: AppColors.secondaryColor,
//               borderRadius: BorderRadius.circular(20.r),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.max,
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 UIHelper.verticalSpace(10.h),
//                 Image.asset(Assets.icons.star.path, color: AppColors.cFFFFFF),
//                 UIHelper.verticalSpace(130.h),
//                 Image.asset(Assets.icons.star.path, color: AppColors.cFFFFFF),
//                 UIHelper.verticalSpace(50.h),
//               ],
//             ),
//           ),
//           UIHelper.horizontalSpace(10.w),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               item(
//                 title: "Today",
//                 desc:
//                     "Start your free trail and explore how Alysis supports your daily flow",
//               ),
//               UIHelper.verticalSpace(50.h),
//               item(
//                 title: "Day 14",
//                 desc:
//                     "Start your free trail and explore how Alysis supports your daily flow",
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget item({required String title, required String desc}) {
//     return SizedBox(
//       width: 0.5.sw,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: TextFontStyle.textStyle20c385B66Manrope600),
//           UIHelper.verticalSpace(10.h),
//           Text(
//             desc,
//             style: TextFontStyle.textStyle14c385B66Quicksand500.copyWith(
//               color: AppColors.c385B66.withValues(alpha: 0.8),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget bottomItem() {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
//       // color: AppColors.secondaryColor,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Text(
//             "14 days free, then \$7.99/month",
//             style: TextFontStyle.textStyle20c385B66Manrope600,
//           ),
//           UIHelper.verticalSpace(16.h),
//           Text(
//             textAlign: TextAlign.center,
//             "start free trail today by add your card only,You can cnacel the payment anytime defore 14 days",
//             style: TextFontStyle.textStyle12c385B66Manrope500.copyWith(
//               color: AppColors.c385B66.withValues(alpha: 0.8),
//             ),
//           ),
//           UIHelper.verticalSpace(16.h),
//           Chip(
//             label: Text(
//               "Secured by Apple & Google",
//               style: TextFontStyle.textStyle12c385B66Manrope500.copyWith(),
//             ),
//             backgroundColor: Colors.transparent,
//             shape: StadiumBorder(
//               side: BorderSide(color: AppColors.allPrimaryColor, width: 2.w),
//             ),
//           ),
//           UIHelper.verticalSpace(16.h),
//           SizedBox(
//             height: 110.h,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 const SubscriptionCheckCard(
//                   title: "Monthly",
//                   desc: "\$9.99/month",
//                 ),
//                 const Spacer(),
//                 SizedBox(
//                   height: 110.h,
//                   child: Stack(
//                     children: [
//                       const Align(
//                         alignment: Alignment.bottomCenter,
//                         child: SubscriptionCheckCard(
//                           title: "Yearly",
//                           desc: "\$7.99/month",
//                         ),
//                       ),
//                       Positioned(
//                         top: 0.h,
//                         left: 18.w,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: 15.w,
//                             vertical: 8.h,
//                           ),
//                           decoration: BoxDecoration(
//                             color: AppColors.c6AB4A7,
//                             borderRadius: BorderRadius.circular(20.r),
//                           ),
//                           child: Text(
//                             "20% disccound",
//                             style: TextFontStyle.textStyle12cFFFFFFManrope600,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class SubscriptionCheckCard extends StatefulWidget {
//   const SubscriptionCheckCard({
//     super.key,
//     required this.title,
//     required this.desc,
//   });
//   final String title;
//   final String desc;

//   @override
//   State<SubscriptionCheckCard> createState() => _SubscriptionCheckCardState();
// }

// class _SubscriptionCheckCardState extends State<SubscriptionCheckCard> {
//   bool isCheckd = false;
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 150.w,
//       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10.r),
//         color: AppColors.c385B66.withValues(alpha: .8),
//         border: Border.all(color: AppColors.allPrimaryColor),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 widget.title,
//                 style: TextFontStyle.textStyle14cFFFFFFManrope500.copyWith(
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//               Checkbox(
//                 value: isCheckd,
//                 onChanged: (value) {
//                   setState(() {
//                     isCheckd = !isCheckd;
//                   });
//                 },
//                 checkColor: AppColors.cFFFFFF,
//                 activeColor: AppColors.c6AB4A7,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(4.r)),
//                 ),
//                 side: BorderSide(color: AppColors.cFFFFFF, width: 1.w),
//                 splashRadius: 1,
//                 materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                 visualDensity: VisualDensity.compact,
//               ),
//             ],
//           ),
//           UIHelper.verticalSpace(10.h),
//           Text(
//             widget.desc,
//             style: TextFontStyle.textStyle16cFFFFFFManrope700.copyWith(
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
