import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';

const List<String> classList = <String>[
  'Grade 4 - (Class Name)',
  'Grade 5 - (Class Name)',
  'Grade 6 - (Class Name)',
  'Grade 7 - (Class Name)',
  'Grade 8 - (Class Name)',
];

class DropDownWidgets extends StatefulWidget {
  const DropDownWidgets({super.key});

  @override
  State<DropDownWidgets> createState() => _DropDownWidgetsState();
}

class _DropDownWidgetsState extends State<DropDownWidgets> {
  String dropdownValue = classList.first;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      color: AppColors.cFFFFFF,
      onSelected: (value) {
        if (value == 'create_new') {
          _onCreateNewClass();
        } else {
          setState(() {
            dropdownValue = value;
          });
        }
      },

      itemBuilder: (context) {
        return [
          ...classList.map((value) {
            return PopupMenuItem<String>(
              value: value,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    value,
                    style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                      color: AppColors.c595C53,
                    ),
                  ),
                  if (dropdownValue == value)
                    Icon(Icons.check, size: 18.sp, color: Colors.black),
                ],
              ),
            );
          }),

          PopupMenuDivider(),
          PopupMenuItem<String>(
            value: 'create_new',
            child: Row(
              children: [
                Icon(Icons.add, size: 18.sp),
                SizedBox(width: 8.w),
                Text(
                  'Create New Class',
                  style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c595C53,
                  ),
                ),
              ],
            ),
          ),
        ];
      },
      child: Container(
        height: 44.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: AppColors.cFFFFFF,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.cDFE3E8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              dropdownValue,
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
              ),
            ),
            const Icon(Icons.keyboard_arrow_down),
          ],
        ),
      ),
    );
  }

  void _onCreateNewClass() {
    debugPrint('Create New Class Clicked');
  }
}
