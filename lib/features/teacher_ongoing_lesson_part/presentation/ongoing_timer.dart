import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/helpers/navigation_service.dart';

import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';

class OngoingTimerScreen extends StatelessWidget {
  const OngoingTimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.c000000,
      body: Center(
        child: Container(
          width: size.width * 0.9,
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
            vertical: size.height * 0.035,
          ),
          decoration: BoxDecoration(
            color: AppColors.cFFFFFF,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    NavigationService.goBack;
                  },
                ),
              ),
               SizedBox(height: 8.h),  
               Text(
                "Quiet Entry to Lesson",
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 20.sp,
                  color: AppColors.c000000,
                )
              ),
              UIHelper.verticalSpace(7.h),
              Text(
                "Students quietly prepare for the lesson. Stay calm and get ready to begin.",
                textAlign: TextAlign.center,
                style: TextFontStyle.textFontStyleManropeRegular14W400.copyWith(
                  color: AppColors.c595C53,
                ),
              ),
              
              UIHelper.verticalSpaceMedium,
              
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: size.width * 0.45,
                    height: size.width * 0.45,
                    child: CircularProgressIndicator(
                      value: 0.85,
                      strokeWidth: 10,
                      backgroundColor: const Color(0xFFF2E6D8),
                      valueColor:  AlwaysStoppedAnimation(
                        AppColors.c176EC3,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children:  [
                      Text(
                        "02:51",
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                          fontSize: 44.sp,
                          color: AppColors.c000000,
                        ),
                      ),
                      UIHelper.verticalSpace(4.h),
                      Text(
                        "⏸ Pause",
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                          color: AppColors.c595C53,
                        )
                      ),
                    ],
                  ),
                ],
              ),
                UIHelper.verticalSpaceMedium,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.cBAE6FD,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  "Reward: +20 points",
                  style: TextStyle(
                    color: AppColors.c2ECC71,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              UIHelper.verticalSpaceMedium,
             
              _OutlineButton(
                text: "+ 1 minute",
                onTap: () {},
              ),
        
              UIHelper.verticalSpace(12.h),
             
              _OutlineButton(
                text: "- 1 minute",
                onTap: () {},
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.cD4183D,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                  icon: Icon(Icons.stop_circle_outlined,color: AppColors.cFFFFFF,),
                  label:  Text(
                    "Stop",
                    style: 
                      TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                        fontSize: 16.sp,
                        color: AppColors.cFFFFFF,
                      ),
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _OutlineButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _OutlineButton({
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          side:  BorderSide(color: AppColors.cC4CDD5,),
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
            fontSize: 16.sp,
            color: AppColors.c595C53,
          ),
        ),
      ),
    );
  }
}
