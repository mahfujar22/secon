import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/settings/presentation/invites_request/widgets/sent_invitations/sent_invitation_details.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../../../../common/common_text_container.dart';
import '../../../../../../gen/colors.gen.dart';

class SentInvitationWidget extends StatelessWidget {
  SentInvitationWidget({super.key});

  final List<Map<String, String>> details = [
    {'email': 'mark@gmail.com', 'status': 'Pending'},
    {'email': 'sarah@gmail.com', 'status': 'Pending'},
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:  EdgeInsets.all(20.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding:EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sent Invitations',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 18.sp,
                color: AppColors.c000000,
              ),
            ),

            UIHelper.verticalSpace(20.h),

            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Teacher Email',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Status',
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          detail['email']!,
                          style: TextFontStyle.textFontStyleFigtree14W400
                              .copyWith(color: AppColors.c595C53),
                        ),

                        CommonTextContainer(

                          name: detail["status"]!,
                          bgColor: AppColors.cFAF5BF,
                          width: 60.w,

                          textStyle: TextFontStyle.textFontStyleFigtree14W400
                              .copyWith(color: AppColors.c919191),
                        ),
                        UIHelper.verticalSpace(10),
                        InkWell(
                          onTap: () async {
                            final result = await showMenu<String>(
                              context: context,
                              position:  RelativeRect.fromLTRB(
                                100.w,
                                100.h,
                                0.w,
                                0.h,
                              ),
                              items: const [
                                PopupMenuItem(
                                  value: 'view',
                                  child: Text('View Details'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Cancel'),
                                ),
                                PopupMenuItem(
                                  value: 'again',
                                  child: Text('Resend'),
                                ),
                              ],
                            );

                            if (result == 'view') {
                              SentInvitationDetails.show(context);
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
