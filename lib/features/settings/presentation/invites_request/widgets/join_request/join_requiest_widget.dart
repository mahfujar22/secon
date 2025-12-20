import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/settings/presentation/invites_request/widgets/join_request/join_request_details.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../../../../gen/colors.gen.dart';

class JoinRequiestWidget extends StatelessWidget {
  JoinRequiestWidget({super.key});

  final List<Map<String, String>> details = [
   
    {'teachertname': 'Sarah Cohen', 'date': '21/03/2025'},
    {'teachertname': 'Michael Stone', 'date': '21/03/2025'},
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:EdgeInsets.all(20.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Join Requests from Teachers',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 18.sp,
                color: AppColors.c000000,
              ),
            ),
            Text(
              'Teachers who entered your class secret code\n will appear here for approval',
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
              ),
            ),

            UIHelper.verticalSpace(20.h),

            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Teacher Name',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Date',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                  ),
                ),
                Text(
                  'Actions',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                ),
              ],
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: details.length,
              itemBuilder: (context, index) {
                final detail = details[index];

                return Column(
                  children: [
                    UIHelper.verticalSpace(12.h),
                    Divider(color: AppColors.cF0F0F0, thickness: 2),
                    UIHelper.verticalSpace(6.h),

                    Row(
                      children: [
                    
                        Expanded(
                          flex: 3,
                          child: Text(
                                detail['teachertname']!,
                                style: TextFontStyle
                                    .textFontStyleFigtree14W400
                                    .copyWith(color: AppColors.c595C53),
                              ),
                        ),

                        Expanded(
                          flex: 3,
                          child: Text(
                            detail['date']!,
                            style: TextFontStyle
                                .textFontStyleFigtree14W400
                                .copyWith(color: AppColors.c595C53),
                          ),
                        ),

                        InkWell(
                          onTap: () async {
                            final result = await showMenu<String>(
                              context: context,
                              position:  RelativeRect.fromLTRB(
                                  100.w, 100.h, 0.w, 0.h),
                              items: const [
                                PopupMenuItem(
                                  value: 'view',
                                  child: Text('View Details'),
                                ),
                                PopupMenuItem(
                                  value: 'done',
                                  child: Text('Approve'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Reject'),
                                ),
                              ],
                            );

                            if (result == 'view') {
                              JoinRequestDetails.show(context);
                            }

                          },
                          child: Icon(
                            Icons.more_vert,
                            size: 20.sp,
                            color: AppColors.c000000,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

