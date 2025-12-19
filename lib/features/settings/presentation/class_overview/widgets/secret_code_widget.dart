import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/common/custom_form_field.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/toast.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class SecretCodeWidget extends StatelessWidget {
  const SecretCodeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController passwordController = TextEditingController();
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: AppColors.cFFFFFF,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              'Class Secret Code',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                color: AppColors.c000000,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'Use this code to invite subject teachers to join your class',
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
              ),
            ),
            UIHelper.verticalSpace(16.h),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: CustomFormField(
                    fillColor: AppColors.cFFFFFF,
                    focusBorderColor: AppColors.cF0F0F0,
                    enableBorderColor: AppColors.cF0F0F0,
                    controller: passwordController,
                    hintText: '********',
                    isPass: true,
                    isObsecure: true,
                    suffixIcon: Icon(Icons.remove_red_eye_outlined),
                  ),
                ),
                UIHelper.horizontalSpace(12.h),

                Expanded(
                  flex: 1,
                  child: CustomButton(
                    onTap: ToastUtil.showSuccessMessage.toString,
                    name: "Copy",
                    fontColor: AppColors.c000000,
                    icon: Icon(Icons.copy),
                    bgColor: AppColors.cECEDF0,
                     borderColor: AppColors.cECEDF0,
                    height: 48.h,
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(16.h),
            CustomButton(
              onTap: ToastUtil.showSuccessMessage.toString,
              name: "Generate New Code",
              textStyle: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c3D3C36,
              ),
              icon: Icon(Icons.circle_sharp),
              bgColor: AppColors.cECEDF0,
              borderColor: AppColors.cECEDF0,
            ),
          ],
        ),
      ),
    );
  }
}
