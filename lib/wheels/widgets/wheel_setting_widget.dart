import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

import '../../helpers/ui_helpers.dart';

class WheelSettingWidget extends StatefulWidget {
  const WheelSettingWidget({Key? key}) : super(key: key);

  @override
  State<WheelSettingWidget> createState() => _WheelSettingWidgetState();
}

class _WheelSettingWidgetState extends State<WheelSettingWidget> {
  String selectedButton = "Students of Class";

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 12.h),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Wheel Settings",
              style:TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                color: AppColors.c3D3C36,fontSize: 16.sp,
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              "Wheel type",
              style:TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c3D3C36,
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                _buildButton("Students of Class"),
                _buildButton("Feelings"),
                _buildButton("Holidays observances"),
                _buildButton("Values"),
                _buildButton("Customized list"),
              ],
            ),
          UIHelper.verticalSpace(16.h),
            Row(
              children: [
                  Text("Sound", style:  TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    color: AppColors.c3D3C36,
                    ),),
                    UIHelper.horizontalSpace(4.w),
                 
                Icon(Icons.check_box, color: Colors.grey, size: 20.sp),
              
              
                Spacer(),
                Text("Remove item after selection",style:  TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    color: AppColors.c3D3C36,
                    ),),
                SizedBox(width: 5.w),
                Icon(Icons.indeterminate_check_box_outlined, color: Colors.grey, size: 20.sp),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String text) {
    final bool isSelected = selectedButton == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedButton = text;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.c2A6EF7 : AppColors.cFFFFFF,
          border: Border.all(
            color: isSelected ? AppColors.c2A6EF7 : AppColors.cC4CDD5,
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Text(
          text,
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            color: isSelected ? AppColors.cFFFFFF : AppColors.c3D3C36,
            
          ),
        ),
      ),
    );
  }
}
