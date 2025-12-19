import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../common/custom_button.dart';
import '../../../helpers/navigation_service.dart';

class EditAdjustedValuesScreen extends StatefulWidget {
  const EditAdjustedValuesScreen({super.key});

  @override
  State<EditAdjustedValuesScreen> createState() =>
      _EditAdjustedValuesScreenState();
}

class _EditAdjustedValuesScreenState extends State<EditAdjustedValuesScreen> {
  final List<Map<String, dynamic>> items = [
    {"title": "Value of the Month", "value": 10},
    {"title": "Perseverance", "value": 10},
    {"title": "Order & Cleanliness", "value": 10},
  ];

  void addNewItem() {
    setState(() {
      items.add({"title": "New Value", "value": 0});
    });
  }

  void removeItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpaceMedium,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:[
                  Text(
                    'Edit Adjusted values',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                      fontSize: 18.sp,
                      color: AppColors.c3D3C36,
                    )
                  ),
                  IconButton(
                    onPressed: () { 
                      NavigationService.goBackCall();
                    },
                    icon: Icon(Icons.close),
                    
                  ),
                ],
              ),
              
               Text(
                'Customize add button settings and Edit Adjusted values according to your needs.',
                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.c3D3C36,
                )
              ),
      
              UIHelper.verticalSpace(16.h),
              ...List.generate(items.length, (index) {
                return Container(
                  width: double.infinity,
                  height: 68.h,
                  margin: EdgeInsets.only(bottom: 12.h),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.cDFE3E8),
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: TextFormField(
                              initialValue: items[index]['title'],
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(8.w),
                          Expanded(
                            flex: 2,
                            child: TextFormField(
                              textAlign: TextAlign.center,
                              initialValue: items[index]['value'].toString(),
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 44.w,
                            height: 44.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: AppColors.cFFFFFF,
                              border: Border.all(
                                color: AppColors.cF0F0F0,
                                width: 2,
                              ),
                            ),
                            child: InkWell(
                              onTap: () => removeItem(index),
                              child: const Icon(
                                Icons.delete,
                                color: AppColors.cD4183D,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
              UIHelper.verticalSpace(8.h),
              CustomButton(
                onTap: addNewItem,
                name: 'Add New a Button',
                bgColor: AppColors.c4CAF50,
                icon: Icon(Icons.add, color: AppColors.cFFFFFF),
              ),
              UIHelper.verticalSpaceMedium,
              CustomButtonTow(
                name: 'save changes',
                onCallBack: () {},
                context: context,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
