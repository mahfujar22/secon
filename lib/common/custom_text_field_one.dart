import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';


class CommonTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String? labelText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;
  final VoidCallback? onSuffixTap;

  const CommonTextField({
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
  });


  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextFormField(
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        obscureText: widget.obscureText,
        validator: widget.validator,
        style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
          fontSize: 14.sp,
          color: AppColors.c919191
        ),

        decoration: InputDecoration(
          labelText: widget.labelText,
          hintText: widget.hintText,
          prefixIcon: widget.prefixIcon != null
              ? Icon(widget.prefixIcon,size: 20,
             color: AppColors.c6B6B6B
          )
              : null,
          suffixIcon: widget.suffixIcon != null
              ? IconButton(
            onPressed: widget.onSuffixTap,
            icon: Icon(
              widget.obscureText ? Icons.visibility_off : Icons.visibility,
                color: AppColors.c6B6B6B,
            ),
          )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.cEBEBEB,
              width: 2,
              
            ),
            borderRadius: BorderRadius.circular(12.r), 
          ),
        ),
      ),
    );
  }
}