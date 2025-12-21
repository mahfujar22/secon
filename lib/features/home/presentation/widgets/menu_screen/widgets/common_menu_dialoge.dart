import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/constants/text_font_style.dart';

import '../../../../../../gen/colors.gen.dart';

class CommonMenuDialoge extends StatelessWidget {
  const CommonMenuDialoge({super.key});

  // 🔹 show dialog
  static void show(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return const CommonMenuDialoge();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: SizedBox(
        width: 260.w, 
        height: 200.h, 
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Profile Changed\nSuccessfully",
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                 fontSize: 20.sp,
                 color: AppColors.c212B36
                )
              ),
              SizedBox(height: 24.h),
              CustomButton(
                onTap: () {
                  Navigator.pop(context);
                },
                name: "Go Back",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
