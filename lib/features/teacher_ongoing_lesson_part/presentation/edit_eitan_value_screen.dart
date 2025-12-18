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
    {"icon": Icons.sentiment_satisfied, "color": Colors.deepOrange, "title": "Derech Erets", "value": 10},
    {"icon": Icons.eco, "color": Colors.green, "title": "Responsibility", "value": 10},
    {"icon": Icons.star_border, "color": Colors.blue, "title": "Integrity", "value": 10},
    {"icon": Icons.trending_up, "color": Colors.amber, "title": "Improvement", "value": 10},
    {"icon": Icons.favorite_border, "color": Colors.orange, "title": "Kindness", "value": 10},
    {"icon": Icons.volunteer_activism, "color": Colors.purple, "title": "Respect", "value": 10},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: Column(
        children: [
          Padding(
            padding:  EdgeInsets.all(UIHelper.kDefaulutPadding()),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIHelper.verticalSpaceMedium,
                Text(
                  'Definitions of Eitan values',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                    fontSize: 18.sp,
                    //color: AppColors.c3D3C36,
                  )
                ),
                Text(
                  'Customize this classroom Eitan’s values according to your needs.',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                SizedBox(height: 20.h),
                ...List.generate(values.length, (index) {
                  final item = values[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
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
                          child: Icon(item['icon'], color: Colors.white),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: TextFormField(
                            initialValue: item['title'],
                            decoration: const InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Container(
                          width: 50.w,
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade200),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Center(
                            child: Text(
                              item['value'].toString(),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                CustomButtonTow(
                    name: 'Save Change',
                    onCallBack: (){},
                    context: context
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}