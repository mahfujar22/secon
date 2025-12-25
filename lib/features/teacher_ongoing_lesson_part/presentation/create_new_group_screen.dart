import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button_two.dart';
import 'package:yanivash/common/custom_text_field_one.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/create_screen_value_card.dart';
import 'package:yanivash/features/teacher_ongoing_lesson_part/widgets/groups_tools_widgets.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/navigation_service.dart';

class CreateNewGroupScreen extends StatefulWidget {
  const CreateNewGroupScreen({super.key});

  @override
  State<CreateNewGroupScreen> createState() => _CreateNewGroupScreenState();
}

class _CreateNewGroupScreenState extends State<CreateNewGroupScreen> {
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _groupOneTEController = TextEditingController();
  final TextEditingController _groupTwoTEController = TextEditingController();
  final TextEditingController _groupThreeTEController = TextEditingController();

  int? selectedIndex;

  final List<Map<String, dynamic>> cardData = [
    {
      'icon': Icons.numbers,
      'title': 'Random\ndistribution',
      'subTitle': 'Automatic division of all Student into groups',
    },
    {
      'icon': Icons.people,
      'title': 'Division With Student names',
      'subTitle': 'Creating empty groups for manual classroom distribution',
    },
    {
      'icon': Icons.people,
      'title': ' Separated Random distribution',
      'subTitle': 'boys and girls in separted groups',
    },
    {
      'icon': Icons.settings,
      'title': 'Custom division',
      'subTitle': 'Manual selection of student for each group',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            NavigationService.goBack;
          },
          icon: Icon(
            Icons.arrow_back,
            size: 25,
            color: AppColors.allPrimaryColor,
          ),
        ),
        title: Text(
          'Back',
          style: TextFontStyle.textFontStyleFigtreeRegular16W400.copyWith(
            fontSize: 14.sp,
            color: AppColors.allPrimaryColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UIHelper.kDefaulutPadding()),
          child: Column(
            children: [
              GridView.builder(
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: cardData.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = cardData[index];
                  return CreateScreenValueCard(
                    backgroundColor: selectedIndex == index
                        ? AppColors.allPrimaryColor.withOpacity(0.1)
                        : AppColors.cFFFFFF,
                    icon: Icon(item['icon'] as IconData),
                    title: item['title'] as String,
                    subTitle: item['subTitle'] as String,
                    onTap: () {
                      setState(() {
                        if (selectedIndex == index) {
                          selectedIndex = null;
                        } else {
                          selectedIndex = index;
                        }
                      });
                    },
                  );
                },
              ),
        
              UIHelper.verticalSpaceMedium,
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.cFFFFFF,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppColors.cF4F6F8, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How do you want to divide the class?',
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(color: AppColors.c3D3C36),
                      ),
                      UIHelper.verticalSpace(12.h),
                      Row(
                        children: [
                          Text(
                            'Number of Groups:',
                            style: TextFontStyle.textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  color: AppColors.c3D3C36,
                                  fontSize: 14.sp,
                                ),
                          ),
                          UIHelper.horizontalSpace(16.w),
                          Container(
                            height: 32.h,
                            width: 48.w,
                            decoration: BoxDecoration(
                              color: AppColors.cEBEBEB,
                              borderRadius: BorderRadius.circular(28.r),
                            ),
                            child: Center(
                              child: Text(
                                '03',
                                textAlign: TextAlign.center,
                                style: TextFontStyle
                                    .textFontStyleFigtreeRegular16W400
                                    .copyWith(
                                      fontSize: 14.sp,
                                      color: AppColors.c3D3C36,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpace(14.h),
                      Text('Project Title Name',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  color: AppColors.c3D3C36,
                                  fontSize: 14.sp,
                                ),
                      ),
                      UIHelper.verticalSpace(6.h),
                       CommonTextField(
                      controller: _nameTEController,
                      hintText: 'e,g, Project Teams',
                      ),
                      UIHelper.verticalSpace(14.h),
                         Text('Name of Group',
                        style: TextFontStyle.textFontStyleFigtreeRegular16W400
                                .copyWith(
                                  color: AppColors.c3D3C36,
                                  fontSize: 14.sp,
                                ),
                      ),
                      UIHelper.verticalSpace(8.h),
                        CommonTextField(
                      controller: _groupOneTEController,
                      hintText: 'e,g,. Groups 1',
                      ),
                        UIHelper.verticalSpace(8.h),
                        CommonTextField(
                      controller: _groupTwoTEController,
                      hintText: 'e,g,. Groups 2',
                      ),
                        UIHelper.verticalSpace(8.h),
                        CommonTextField(
                      controller: _groupThreeTEController,
                      hintText: 'e,g,. Groups 3',
                      ),
                      UIHelper.verticalSpace(8.h),
                       GroupToolsWidgets(
                        gradientColors: [AppColors.allPrimaryColor, AppColors.allPrimaryColor],
                         icon: Icon(Icons.shuffle, size: 25, color: AppColors.cFFFFFF),
                         title: 'Generate Groups',
                        border: 1,
                          textStyle: TextFontStyle.textFontStyleFigtreeBold24W600
                      .copyWith(fontSize: 14.sp, color: AppColors.cFFFFFF),
                      onTap: () {},
                    ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
   _nameTEController.dispose();
   _groupOneTEController.dispose();
   _groupTwoTEController.dispose();
   _groupThreeTEController.dispose();
    super.dispose();
  }

}

