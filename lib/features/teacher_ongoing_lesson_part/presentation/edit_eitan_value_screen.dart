import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class EditEitanValuesScreen extends StatefulWidget {
  const EditEitanValuesScreen({super.key});

  @override
  State<EditEitanValuesScreen> createState() => _EditEitanValuesScreenState();
}

class _EditEitanValuesScreenState extends State<EditEitanValuesScreen> {
  final List<Map<String, dynamic>> values = [
    {
      "icon": Icons.sentiment_satisfied,
      "color": AppColors.cFF6900,
      "title": "Derech Erets",
      "value": 10,
    },
    {
      "icon": Icons.eco,
      "color": AppColors.c4CAF50,
      "title": "Responsibility",
      "value": 10,
    },
    {
      "icon": Icons.star_border,
      "color": AppColors.c176EC3,
      "title": "Integrity",
      "value": 10,
    },
    {
      "icon": Icons.trending_up,
      "color": AppColors.cF79300,
      "title": "Improvement",
      "value": 10,
    },
    {
      "icon": Icons.favorite_border,
      "color": AppColors. cF79300,
      "title": "Kindness",
      "value": 10,
    },
    {
      "icon": Icons.volunteer_activism,
      "color": AppColors. cA855F7,
      "title": "Respect",
      "value": 10,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpaceLarge,
                  Text(
                    'Definitions of Eitan values',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(fontSize: 18.sp, color: AppColors.c3D3C36),
                  ),
                  Text(
                    'Customize this classroom Eitan’s values according to your needs.',
                    style: TextFontStyle.textFontStyleFigtreeRegular16W400
                        .copyWith(fontSize: 14.sp, color: AppColors.c3D3C36),
                  ),
        
                  UIHelper.verticalSpaceMedium,
                  ...List.generate(values.length, (index) {
                    final item = values[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 12.h),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.cDFE3E8),
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44.w,
                            height: 44.h,
                            decoration: BoxDecoration(
                              color: item['color'],
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Icon(item['icon'], color: AppColors.cFFFFFF),
                          ),
        
                          UIHelper.horizontalSpace(12.w),
                          Expanded(
                            child: TextFormField(
                              initialValue: item['title'],
                              decoration: InputDecoration(
                                isDense: true,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(6),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          UIHelper.horizontalSpace(7.w),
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
                            child: Center(
                              child: Text(
                                item['value'].toString(),
                                style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
                                  fontSize:14.sp,
                                  color: AppColors.c595C53,
                                )
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  UIHelper.verticalSpaceMedium,
                  CustomButtonTow(
                    name: 'Save Change',
                    onCallBack: () {},
                    context: context,
                  ),



                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
