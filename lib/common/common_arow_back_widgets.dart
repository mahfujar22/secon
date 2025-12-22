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
        child: Container(
          //radius: 18.r,
        //  backgroundColor: AppColors.cEEEEEE,
       
          height: 36.h,
          width: 36.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
           // color: AppColors.cEEEEEE,
           color: Colors.transparent,
           border: Border.all(color: AppColors.cF4F6F8, width: 1),

          ),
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