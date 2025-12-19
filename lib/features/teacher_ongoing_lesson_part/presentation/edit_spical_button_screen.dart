import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../gen/colors.gen.dart';

class EditSpicalButtonScreen extends StatefulWidget {
  const EditSpicalButtonScreen({super.key});

  @override
  State<EditSpicalButtonScreen> createState() =>
      _EditSpecialButtonDialogState();
}

class _EditSpecialButtonDialogState extends State<EditSpicalButtonScreen> {
  int bonusPoints = 20;
  int deductPoints = 10;

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isMobile ? double.infinity : 400,
          minWidth: isMobile ? 0 : 300,
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        child: Padding(
          padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Edit Special button",
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(fontSize: 18.sp, color: AppColors.c3D3C36),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => NavigationService.goBackCall(),
                  ),
                ],
              ),

              Text(
                "Customize button settings and Edit Adjusted values according to your needs.",
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.c3D3C36,
                ),
              ),
              UIHelper.verticalSpaceMedium,
              _buildNumberRow(
                label: "Bonus Points",
                value: bonusPoints,
                onChanged: (val) => setState(() => bonusPoints = val),
              ),
              UIHelper.verticalSpaceMedium,
              _buildNumberRow(
                label: "Deduct point",
                value: deductPoints,
                onChanged: (val) => setState(() => deductPoints = val),
              ),
              UIHelper.verticalSpaceMedium,
              CustomButtonTow(name: "Save Changes",
              onCallBack: () {
                
                debugPrint(
                  "Saved: Bonus = $bonusPoints, Deduct = $deductPoints",
                );
               
              }, 
              context: context
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberRow({
    required String label,
    required int value,
    required ValueChanged<int> onChanged,
  }) {
    return Container(
      height: 68.h,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cDFE3E8),
        borderRadius: BorderRadius.circular(14.r),
      ),

      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                label,
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.c595C53,
                ),
              ),
            ),
          ),
          UIHelper.horizontalSpace(12.w),
          Container(
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: AppColors.cFFFFFF,
              border: Border.all(color: AppColors.cF0F0F0, width: 2),
            ),
            child: TextFormField(
              initialValue: value.toString(),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                fontSize: 14.sp,
                color: AppColors.c595C53,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              onChanged: (text) {
                final newVal = int.tryParse(text) ?? 0;
                if (newVal >= 0 && newVal <= 100) {
                  onChanged(newVal);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

}
