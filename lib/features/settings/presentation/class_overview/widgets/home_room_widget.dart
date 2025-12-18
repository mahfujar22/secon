import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

class HomeRoomWidget extends StatelessWidget {
  const HomeRoomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: AppColors.cFFFFFF,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Class Secret Code',
              style: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                color: AppColors.c000000,
                fontSize: 18.sp,
              ),
            ),

            ListTile(
              leading: Icon(Icons.person_outline_rounded),
              title: Text(
                'Rachel Green',
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c3D3C36,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text(
                'rachel.green@gmail.com',
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c3D3C36,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
