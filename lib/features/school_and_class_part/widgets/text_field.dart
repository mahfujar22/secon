import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

class CustomTextFromField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? labelText;

  final IconData? prefixIcon;
  final IconData? suffixIcon;

  /// 🔹 Manually icon color set করার জন্য
  final Color? prefixIconColor;
  final Color? suffixIconColor;

  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;

  const CustomTextFromField({
    super.key,
    required this.controller,
    required this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixIconColor,
    this.suffixIconColor,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
          fontSize: 14.sp,
          color: AppColors.c919191,
        ),
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,

          /// 🔹 Prefix Icon
          prefixIcon: prefixIcon != null
              ? Icon(
            prefixIcon,
            color: prefixIconColor ?? AppColors.cDDDDDD,
          )
              : null,

          /// 🔹 Suffix Icon
          suffixIcon: suffixIcon != null
              ? Icon(
            suffixIcon,
            color: suffixIconColor ?? AppColors.cDDDDDD,
          )
              : null,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.cDDDDDD),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.cDDDDDD),
          ),
        ),
      ),
    );
  }
}
