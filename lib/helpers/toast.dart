// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:yanivash/gen/colors.gen.dart';


import '../constants/text_font_style.dart';

final class ToastUtil {
  ToastUtil._();

  static void showErrorMessage({required String message, String? title}) {
    Get.snackbar(
      titleText: Text(
        title ?? "Warning",
        style: TextFontStyle.textFontStyleFigtreeSamiBold24W600.copyWith(
          fontSize: 16.sp,
<<<<<<< HEAD
<<<<<<< HEAD
         // color: AppColors.stateColor,
=======
          color: AppColors.cFF4842,
>>>>>>> ffe46be8e783d3e8d8a40d0914abacea29189ff8
=======
         // color: AppColors.stateColor,
>>>>>>> 558cfdaac275d38a20cc5734fa94811231af45d8
          fontStyle: FontStyle.normal,
        ),
      ),
      messageText: Text(
        message,
        style: TextFontStyle.textFontStyleFigtreeSamiBold24W600.copyWith(
          fontSize: 13.sp,
<<<<<<< HEAD
<<<<<<< HEAD
          //color: AppColors.cyellowEFCA3A,
=======
          color: AppColors.c000000,
>>>>>>> ffe46be8e783d3e8d8a40d0914abacea29189ff8
=======
          //color: AppColors.cyellowEFCA3A,
>>>>>>> 558cfdaac275d38a20cc5734fa94811231af45d8
          fontStyle: FontStyle.normal,
          fontWeight: FontWeight.w400,
        ),
      ),
      "",
      message,
      // backgroundColor: Color.fromARGB(255, 244, 112, 89),
      borderRadius: 26.r,
      margin: EdgeInsets.only(left: 20.w, right: 20.w, top: 8.h, bottom: 12.h),
      snackPosition: SnackPosition.TOP,
    );
  }

  static void showSuccessMessage(String message) {
    Get.snackbar(
      titleText: Text(
        "Successful",
        // style: TextFontStyle.headline16w600CFFFFFFPoppins,
      ),
      messageText: Text(
        message,
        // style: TextFontStyle.headline14w500C242424Poppins.copyWith(
        //   color: AppColors.cFFFFFF,
        // ),
      ),
      "",
      message,
      backgroundColor: AppColors.allPrimaryColor,
      borderRadius: 26.r,
      margin: EdgeInsets.only(left: 20.w, right: 20.w, top: 8.h, bottom: 10.h),
      snackPosition: SnackPosition.TOP,
    );
  }
}
