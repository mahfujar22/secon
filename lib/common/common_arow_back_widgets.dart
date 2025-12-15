import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/gen/colors.gen.dart';
import '../helpers/navigation_service.dart';


class CommonArrowBackWidgets extends StatelessWidget {
  const CommonArrowBackWidgets({super.key, this.onTap,});
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Align(

      alignment: Alignment.center,
      child: GestureDetector(
        onTap: onTap,
        child: CircleAvatar(
          radius: 18.r,
          backgroundColor: AppColors.cEEEEEE,
          child: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: (){
              NavigationService.goBackCall();
            },
          ),
        ),
      ),
    );
  }
}