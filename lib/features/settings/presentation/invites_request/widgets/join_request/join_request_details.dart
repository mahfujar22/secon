import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../common/common_text_container.dart';
import '../../../../../../common/custom_button.dart';
import '../../../../../../constants/text_font_style.dart';
import '../../../../../../gen/colors.gen.dart';
import '../../../../../../helpers/ui_helpers.dart';

class JoinRequestDetails extends StatelessWidget {
  JoinRequestDetails({super.key});
  final List<Map<String, String>> subjectDetails = [
    {'label': 'Teacher Name', 'value': 'Alex Rofel'},
    {'label': 'Teacher Email', 'value': 'mark@gamil.com'},
    {'label': 'School name', 'value': 'Technion Israel Institute'},
    {'label': 'City', 'value': 'Dhaka'},
    {'label': 'City', 'value': 'Dhaka'},
    {'label': 'Institution Symbol', 'value': 'FGHFH256'},
    {'label': 'Requested Date', 'value': '21/03/2025'},
  ];

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return JoinRequestDetails();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 1,
          toolbarHeight: 100.h,
          leading: Padding(
            padding:  EdgeInsets.only(left: 16.w),
            child: Column(
              children: [
                UIHelper.verticalSpace(50.h),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: AppColors.c2E3227,
                    size: 24.sp,
                  ),
                ),
              ],
            ),
          ),
          title: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              UIHelper.verticalSpace(40.h),
              Text(
                "Join Request from Teacher",
                style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                  color: AppColors.c2E3227,
                  fontSize: 18.sp,
                ),
              ),
            ],
          ),
        ),

        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                margin: EdgeInsets.all(20.w),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                color: AppColors.cFFFFFF,
                child: Padding(
                  padding:  EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIHelper.verticalSpaceSmall,
                      Container(
                        height: 220.h,
                        child: ListView.builder(
                          itemCount: subjectDetails.length,
                          itemBuilder: (context, index) {
                            final item = subjectDetails[index];
                            return Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    item['label']!,
                                    style: TextFontStyle
                                        .textFontStyleFigtree14W400
                                        .copyWith(
                                          color: AppColors.c595C53,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                  Text(
                                    item['value']!,
                                    style: TextFontStyle
                                        .textFontStyleFigtreeMedium14W500
                                        .copyWith(
                                          color: AppColors.c3D3C36,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      //  UIHelper.verticalSpace(10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Status',
                            style: TextFontStyle.textFontStyleFigtree14W400
                                .copyWith(
                                  color: AppColors.c595C53,
                                  fontSize: 16.sp,
                                ),
                          ),
                          CommonTextContainer(
                            name: "Progress",
                            bgColor: AppColors.cFAF5BF,
                            textStyle: TextFontStyle.textFontStyleFigtree14W400
                                .copyWith(color: AppColors.c984B00),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpace(24.h),
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              onTap: () => Navigator.pop(context),
                              name: "Approve",
                              bgColor: AppColors.cD4183D,
                              borderColor: AppColors.cDFE3E8,
                               icon: Icon(Icons.check,color: AppColors.cFFFFFF,),
                              textStyle: TextFontStyle
                                  .textFontStyleFigtreeMedium14W500
                                  .copyWith(color: AppColors.cFFFFFF),
                            ),
                          ),
                          UIHelper.horizontalSpace(16.w),
                          Expanded(
                            child: CustomButton(
                              onTap: () {},
                              name: "Reject",
                              bgColor: AppColors.c00A63E,
                              borderColor: AppColors.cDFE3E8,
                              icon: Icon(Icons.close,color: AppColors.cFFFFFF,),
                              textStyle: TextFontStyle
                                  .textFontStyleFigtreeMedium14W500
                                  .copyWith(color: AppColors.cFFFFFF),
                            ),
                          ),
                        ],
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
}
