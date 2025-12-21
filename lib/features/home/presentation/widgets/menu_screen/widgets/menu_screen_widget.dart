import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

class MenuScreenWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isLast;

  const MenuScreenWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
      leading: Container(
        height: 32.h,
        width: 32.w,
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
          color: AppColors.allPrimaryColor, 
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 18.sp,
        ),
      ),
      title: Text(
        title,
        style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
          fontSize: 16.sp,
          color: AppColors.c3D3C36,
        ),
      ),
      trailing: InkWell(
        onTap: onTap,
        child: Icon(Icons.chevron_right,size: 18.sp,color: AppColors.c3D3C36,))
    );
  }
}