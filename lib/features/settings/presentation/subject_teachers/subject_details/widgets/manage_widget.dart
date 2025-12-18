import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/subject_details/widgets/delete_dialoge_widget.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/widgets/bottom_dialoge.dart';

import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/ui_helpers.dart';

class ManageWidget extends StatelessWidget {
  const ManageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
       margin: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              Text(
                '⚠️ Manage Subject Removal',
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  fontSize: 18.sp,
                  color: AppColors.cD4183D,
                ),
              ),
               UIHelper.verticalSpace(4.h),
              Text(
                "If this subject is no longer needed, you can \ndelete it permanently. All related lessons,\n student records, and points will be removed and cannot be restored.",
                style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                  color: AppColors.c595C53,
                ),
              ),
        
              UIHelper.verticalSpace(24.h),
              CustomButton(onTap: () {
            //  BottomDialoge.show(context);  
            DeleteDialogeWiget.show(context); 
              }, name: 'Delete This Subject',bgColor: AppColors.cD4183D,icon: Icon(Icons.delete_forever_outlined,color: AppColors.cFFFFFF,),textStyle: TextFontStyle.textFontStyleFigtreeSamiBold16W600.copyWith(
                color: AppColors.cFFFFFF,fontSize: 14,
              ),)
          ],
        ),
      ),
    );
  }
}