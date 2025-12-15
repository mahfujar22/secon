// import 'dart:io';
// import 'dart:ui';


// import 'package:device_info_plus/device_info_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:intl/intl.dart';

// import '../constants/app_constants.dart';
// import '../gen/assets.gen.dart';
// import 'di.dart';

// Container bgImage({String? bgImage}) {
//   return Container(
//     height: MediaQuery.of(NavigationService.context).size.height,
//     width: MediaQuery.of(NavigationService.context).size.width,
//     decoration: BoxDecoration(
//       image: DecorationImage(
//         image: AssetImage(bgImage ?? Assets.images.loginBgCopy.path),
//         fit: BoxFit.cover,
//       ),
//     ),
//   );
// }

// String formatTimeOfDay(TimeOfDay time) {
//   final hour = time.hourOfPeriod == 0
//       ? 12
//       : time.hourOfPeriod; // Convert 0 to 12 for AM/PM format
//   final period = time.period == DayPeriod.am ? "AM" : "PM";
//   final minute = time.minute.toString().padLeft(
//     2,
//     '0',
//   ); // Add leading zero to minutes if needed
//   return "$hour:$minute $period";
// }

// Future<String?> pickDate({
//   required BuildContext context,
//   required DateTime startDate,
//   required DateTime endDate,
//   String dateFormat = "yyyy-MM-dd",
// }) async {
//   final DateTime? pickedDate = await showDatePicker(
//     context: context,
//     initialDate: startDate,
//     firstDate: startDate,
//     lastDate: endDate,
//   );

//   if (pickedDate != null) {
//     return DateFormat(dateFormat).format(pickedDate);
//   }
//   return null;
// }

// Future<void> showCustomDatePicker({
//   required BuildContext context,
//   required DateTime initialDate,
//   required DateTime firstDate,
//   required DateTime lastDate,
//   required Function(DateTime) onDatePicked,
// }) async {
//   final DateTime? pickedDate = await showDatePicker(
//     context: context,
//     initialDate: initialDate,
//     firstDate: firstDate,
//     lastDate: lastDate,
//   );

//   if (pickedDate != null) {
//     onDatePicked(pickedDate);
//   }
// }

// String formatDate(DateTime date) {
//   return DateFormat('MM/dd/yyyy').format(date);
// }

// String formatDateYear(DateTime date) {
//   return DateFormat('yyyy-MM-dd').format(date);
// }

// String dashFormatDate(DateTime date) {
//   return DateFormat('MM-dd-yyyy').format(date);
// }

// DateTime formatStringIntoDate(String date) {
//   return DateFormat("MM/dd/yyyy").parse(date);
// }

// Future<void> showCustomTimePicker({
//   required BuildContext context,
//   required TimeOfDay initialTime,
//   required Function(TimeOfDay) onTimePicked,
// }) async {
//   final TimeOfDay? pickedTime = await showTimePicker(
//     context: context,
//     initialTime: initialTime,
//   );

//   if (pickedTime != null) {
//     onTimePicked(pickedTime);
//   }
// }

// String formatTime(TimeOfDay time, BuildContext context) {
//   final now = DateTime.now();
//   final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
//   return TimeOfDay.fromDateTime(dt).format(context);
// }

// String formatedTime(TimeOfDay time) {
//   final hour = time.hourOfPeriod == 0
//       ? 12
//       : time.hourOfPeriod; // Adjusts for 12-hour format
//   final minute = time.minute.toString().padLeft(
//     2,
//     '0',
//   ); // Pads minutes with a leading zero if needed
//   final period = time.period == DayPeriod.am ? 'AM' : 'PM';

//   return '$hour:$minute $period';
// }

// String formatTimeOfDay24Hour(TimeOfDay time) {
//   final int hour = time.hour;
//   final int minute = time.minute;
//   return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
// }

// TimeOfDay convertToTimeOfDay(String timeString) {
//   DateFormat dateFormat = DateFormat("hh:mm a");
//   DateTime dateTime = dateFormat.parse(timeString);
//   return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
// }

// TimeOfDay formatStringToTime(String timeString) {
//   try {
//     final parts = timeString.split(':');
//     final hour = int.parse(parts[0]);
//     final minute = int.parse(parts[1]);
//     return TimeOfDay(hour: hour, minute: minute);
//   } catch (e) {
//     throw FormatException("Invalid time format: $timeString");
//   }
// }

// // Future<void> initInternetChecker() async {
// //   InternetConnectionChecker.createInstance(
// //     checkInterval: const Duration(seconds: 2),
// //   ).onStatusChange.listen((status) {
// //     switch (status) {
// //       case InternetConnectionStatus.connected:
// //         // ToastUtil.showShortToast('Data connection is available.');
// //         break;
// //       case InternetConnectionStatus.disconnected:
// //         ToastUtil.showNoInternetToast();
// //         break;
// //       case InternetConnectionStatus.slow:
// //         ToastUtil.showShortToast('Your internet connection is slow.');
// //         break;
// //     }
// //   });
// // }

// TimeOfDay parseTime(String timeString) {
//   // Example parsing format: "9:00 AM"
//   // Adjust this based on your app's time format (e.g., "hh:mm a")
//   final timeParts = timeString.split(':');
//   if (timeParts.length == 2) {
//     final hour = int.parse(timeParts[0]);
//     final minute = int.parse(timeParts[1].split(' ')[0]);
//     final isPM = timeString.contains('PM');

//     // Adjust hour for AM/PM
//     final adjustedHour = isPM && hour != 12 ? hour + 12 : hour;
//     return TimeOfDay(hour: adjustedHour, minute: minute);
//   }
//   return TimeOfDay.now(); // Default to current time if parsing fails
// }

// Future<void> setInitValue() async {
//   await appData.writeIfNull(kKeyIsLoggedIn, false);
//   await appData.writeIfNull(kKeyIsFirstTime, true);

//   //lisbon
//   // appData.writeIfNull(kKeySelectedLat, 38.74631383626653);
//   // appData.writeIfNull(kKeySelectedLng, -9.130169921874991);
//   //codemen
//   // await appData.writeIfNull(kKeySelectedLat, 22.818285677915657);
//   // await appData.writeIfNull(kKeySelectedLng, 89.5535583794117);

//   var deviceInfo = DeviceInfoPlugin();
//   if (Platform.isIOS) {
//     var iosDeviceInfo = await deviceInfo.iosInfo;
//     appData.writeIfNull(kKeyDeviceID, iosDeviceInfo.identifierForVendor);
//   } else if (Platform.isAndroid) {
//     var androidDeviceInfo = await deviceInfo.androidInfo;
//     appData.writeIfNull(kKeyDeviceID, androidDeviceInfo.id);
//   }
//   await Future.delayed(Duration(seconds: 3));
// }

// void rotation() {
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//     ),
//   );

//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
// }

// void showCustomDialog({
//   required BuildContext context,
//   required String titile,
//   required String subTitile,
//   required String confirmButtonName,
//   required String cancleButtonName,
//   required String text,
//   required String icons,

//   VoidCallback? noTap,
//   required VoidCallback yesTap,
// }) {
//   showDialog(
//     context: context,

//     builder: (context) => BackdropFilter(
//       filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
//       child: Dialog(
//         backgroundColor: Colors.transparent,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.r),
//         ),
//         insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
//         child: Container(
//           width: double.infinity,

//           // margin: EdgeInsets.symmetric(horizontal: 16.w),
//           padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 12.h),
//           decoration: BoxDecoration(
//             color: const Color(0xFFF6F4EC),
//             border: Border.all(color: Colors.white.withAlpha(41), width: 1.5),
//             borderRadius: BorderRadius.circular(20.r),
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Image.asset(img, width: 60.w, height: 60.h),
//               // UIHelper.verticalSpace(16.h),
//               SvgPicture.asset(icons, width: 29.w),
//               UIHelper.verticalSpace(16.h),
//               Text(
//                 textAlign: TextAlign.center,
//                 titile,
//                 style: TextFontStyle.headline24w400c161616Serif.copyWith(
//                   color: AppColors.c6E0B08,
//                 ),
//               ),
//               UIHelper.verticalSpace(16.h),

//               Text(
//                 subTitile,
//                 style: TextFontStyle.headline14w300C161616Glacial.copyWith(
//                   color: AppColors.c404040,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               UIHelper.verticalSpace(12.h),
//               Text(
//                 text,
//                 style: TextFontStyle.headline14w300C161616Glacial.copyWith(
//                   color: AppColors.c6E0B08,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               UIHelper.verticalSpace(24.h),
//               Row(
//                 spacing: 16.w,
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: noTap,
//                       child: Container(
//                         height: 48.h,
//                         padding: EdgeInsets.symmetric(
//                           vertical: 8.h,
//                           horizontal: 10.w,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.transparent,
//                           borderRadius: BorderRadius.circular(100.r),

//                           border: Border.all(
//                             color: AppColors.c6E0B08,
//                             width: 1.w,
//                           ),
//                         ),
//                         child: Center(
//                           child: Text(
//                             cancleButtonName,
//                             style: TextFontStyle.headline14w500C161616Glacial
//                                 .copyWith(color: AppColors.c6E0B08),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     child: CustomButton(
//                       height: 48.h,
//                       onTap: yesTap,
//                       btnName: confirmButtonName,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }

// void showheadlineBottomSheet({
//   required BuildContext context,
//   TextEditingController? searchController,
// }) {
//   final controller = searchController ?? TextEditingController();

//   // Dummy contact list
//   final List<Map<String, String>> contacts = [
//     {'name': 'Marinda Frazier', 'phone': '(123) 456-78910'},
//     {'name': 'John Doe', 'phone': '(987) 654-3210'},
//     {'name': 'Alice Smith', 'phone': '(555) 123-4567'},
//   ];

//   // Selected contacts list
//   final ValueNotifier<Set<int>> selectedIndexes = ValueNotifier({});

//   showModalBottomSheet(
//     isScrollControlled: true,
//     useSafeArea: true,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.only(
//         topLeft: Radius.circular(30),
//         topRight: Radius.circular(30),
//       ),
//     ),
//     context: context,
//     builder: (BuildContext context) {
//       return SizedBox(
//         height: MediaQuery.of(context).size.height * 0.95,
//         child: Padding(
//           padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(24.r),
//               topRight: Radius.circular(24.r),
//             ),
//             child: CustomSettingsBgWidget(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Align(
//                       alignment: Alignment.topRight,
//                       child: InkWell(
//                         onTap: () => Navigator.pop(context),
//                         child: SvgPicture.asset(Assets.icons.closeIcon4),
//                       ),
//                     ),
//                     Center(
//                       child: Text(
//                         "Search Contacts",
//                         style: TextFontStyle.headline16w500c161616Serif
//                             .copyWith(color: AppColors.allPrimaryColor),
//                       ),
//                     ),
//                     UIHelper.verticalSpace(24.h),
//                     CustomFormField(
//                       controller: controller,
//                       prefixIcon: SvgPicture.asset(
//                         Assets.icons.search,
//                         width: 24.w,
//                       ),
//                       fillColor: AppColors.cF6F4EC,
//                       hintText: "Name, Phone Number",
//                       borderRadius: 100.r,
//                     ),
//                     UIHelper.verticalSpace(24.h),

//                     Expanded(
//                       child: ValueListenableBuilder<Set<int>>(
//                         valueListenable: selectedIndexes,
//                         builder: (context, selected, _) {
//                           return ListView.separated(
//                             itemCount: contacts.length,
//                             separatorBuilder: (_, __) =>
//                                 UIHelper.verticalSpace(16.h),
//                             itemBuilder: (context, index) {
//                               final contact = contacts[index];
//                               final isSelected = selected.contains(index);

//                               return InkWell(
//                                 onTap: () {
//                                   // Toggle selection
//                                   final updated = Set<int>.from(selected);
//                                   if (isSelected) {
//                                     updated.remove(index);
//                                   } else {
//                                     updated.add(index);
//                                   }
//                                   selectedIndexes.value = updated;
//                                 },
//                                 splashColor: Colors.transparent,
//                                 highlightColor: Colors.transparent,
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     SvgPicture.asset(
//                                       isSelected
//                                           ? Assets.icons.doneIcons
//                                           : Assets.icons.unseletedIcons,
//                                       width: 24.w,
//                                       height: 24.h,
//                                     ),
//                                     UIHelper.horizontalSpace(16.w),
//                                     Image.asset(
//                                       Assets.images.avatar.path,
//                                       width: 48.w,
//                                       height: 48.h,
//                                     ),
//                                     UIHelper.horizontalSpace(12.w),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         spacing: 4.h,
//                                         children: [
//                                           Text(
//                                             contact['name']!,
//                                             style: TextFontStyle
//                                                 .headline14w300C161616Glacial,
//                                           ),
//                                           Text(
//                                             contact['phone']!,
//                                             style: TextFontStyle
//                                                 .headline12w400C161616Glacial
//                                                 .copyWith(
//                                                   color: AppColors.c837D7D,
//                                                 ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     if (isSelected)
//                                       SvgPicture.asset(
//                                         Assets.icons.inviteIcons,
//                                         width: 105.w,
//                                         height: 36.h,
//                                       ),
//                                   ],
//                                 ),
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),

//                     CustomButton(onTap: () {}, btnName: "Add 2 contacts"),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       );
//     },
//   );
// }
