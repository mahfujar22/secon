import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

class CommonTextFromField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final TextStyle? hintStyle;
  final String? labelText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Color? suffixIconColor;
  final Color? borderColor;
  final double? height;
  final bool obscureText;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;
  final VoidCallback? onSuffixTap;

  const CommonTextFromField({
    super.key,
    required this.controller,
    required this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onSuffixTap,
    this.suffixIconColor,
    this.hintStyle,
    this.borderColor,
    this.height,
  });

  @override
  State<CommonTextFromField> createState() => _CommonTextFromFieldState();
}

class _CommonTextFromFieldState extends State<CommonTextFromField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height ?? 52.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: widget.borderColor ?? AppColors.cDFE3E8),
      ),
      child: TextFormField(
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        obscureText: widget.obscureText,
        validator: widget.validator,
        style: TextFontStyle.textFontStyleManropeRegular14W400,
        decoration: InputDecoration(
          labelText: widget.labelText,
          hintText: widget.hintText,
          hintStyle:
              widget.hintStyle ?? TextFontStyle.textFontStyleFigtree14W400,
          suffixIcon: widget.suffixIcon != null
              ? Icon(
                  widget.suffixIcon,
                  color: widget.suffixIconColor ?? AppColors.c595C53,
                  size: 20.r,
                )
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
        ),
      ),
    );
  }
}
