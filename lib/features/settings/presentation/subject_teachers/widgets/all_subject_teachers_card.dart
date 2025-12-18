import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/common_text_container.dart';
import 'package:yanivash/constants/text_font_style.dart';
import '../../../../../gen/colors.gen.dart';
import '../../../../../helpers/ui_helpers.dart';

class AllSubjectTeachersCard extends StatelessWidget {
  final String name;
  final String? email;
  final String? date;
  const AllSubjectTeachersCard({
    super.key,
    required this.name,
    this.email,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 25,
                  // backgroundImage:AssetImage('') ,
                ),

                UIHelper.horizontalSpace(12.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextFontStyle.textFontStyleFigtreeMedium14W500
                            .copyWith(color: AppColors.c3D3C36, fontSize: 16),
                      ),
                      Text(
                        email!,
                        style: TextFontStyle.textFontStyleFigtree14W400
                            .copyWith(color: AppColors.c595C53),
                      ),

                      UIHelper.verticalSpace(4.h),
                      Text(
                        date!,
                        style: TextFontStyle.textFontStyleFigtree14W400
                            .copyWith(color: AppColors.c595C53),
                      ),
                    ],
                  ),
                ),

                InkWell(
                  onTap: () {
                    showMenu(
                      context: context,
                      position: RelativeRect.fromLTRB(100, 100, 0, 0),
                      items: [
                        PopupMenuItem(
                          value: 'edit',
                          child: Text('View Details'),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete Teacher'),
                        ),
                      ],
                    );
                  },
                  child: Icon(
                    Icons.more_vert,
                    size: 20,
                    color: AppColors.c000000,
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(4.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonTextContainer(
                  name: 'Mathematics',
                  textStyle: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c595C53,
                    fontSize: 12,
                  ),
                ),
                UIHelper.horizontalSpace(6.w),
                CommonTextContainer(
                  name: 'Science',
                  textStyle: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                    color: AppColors.c595C53,
                    fontSize: 12,
                  ),
                ),

                // Container(
                //   width: 86.w,
                //   height: 26.h,
                //   decoration: BoxDecoration(
                //     color: AppColors.cF4F6F8,
                //     borderRadius: BorderRadius.circular(12),
                //   ),
                //   child: FittedBox(
                //     child: Padding(
                //       padding: const EdgeInsets.all(8.0),
                //       child: Text(
                //         'Mathematics',
                //         style: TextFontStyle.textFontStyleFigtree14W400
                //             .copyWith(color: AppColors.c595C53, fontSize: 12),
                //       ),
                //     ),
                //   ),
                // ),
                // UIHelper.horizontalSpace(6.w),
                // Container(
                //   width: 86.w,
                //   height: 26.h,
                //   decoration: BoxDecoration(
                //     color: AppColors.cF4F6F8,
                //     borderRadius: BorderRadius.circular(12),
                //   ),
                //   child: FittedBox(
                //     child: Padding(
                //       padding: const EdgeInsets.all(8.0),
                //       child: Text(
                //         'Science',
                //         style: TextFontStyle.textFontStyleFigtree14W400
                //             .copyWith(color: AppColors.c595C53, fontSize: 12),
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
