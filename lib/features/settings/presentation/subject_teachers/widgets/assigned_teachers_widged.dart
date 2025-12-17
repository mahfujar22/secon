import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import '../../../../../gen/colors.gen.dart';

class AssignedTeachersWidged extends StatelessWidget {
  AssignedTeachersWidged({super.key});

  final List<Map<String, String>> teachers = [
    {'subjectname': 'Mathematics', 'teachername': 'Mr. David Cohen'},
    {'subjectname': 'Science', 'teachername': 'Ms. Sara Levy'},
    {'subjectname': 'English', 'teachername': 'Mr. David Cohen'},
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Subjects and Assigned Teachers',
              style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                fontSize: 18.sp,
                color: AppColors.c000000,
              ),
            ),
            Text(
              'Manage subjects and their assigned teachers',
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
                    'Subject',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Assigned',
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
              itemCount: teachers.length,
              itemBuilder: (context, index) {
                final teacher = teachers[index];

                return Column(
                  children: [
                    UIHelper.verticalSpace(11.5.h),
                    Divider(color: AppColors.cF0F0F0, thickness: 2),
                    UIHelper.verticalSpace(6.h),
                    Row(
                      children: [
                        /// Subject
                        Expanded(
                          flex: 3,
                          child: Row(
                            children: [
                              Icon(
                                Icons.menu_book_outlined,
                                size: 20,
                                color: AppColors.c595C53,
                              ),
                              UIHelper.horizontalSpace(6.w),
                              Text(
                                teacher['subjectname']!,
                                style: TextFontStyle.textFontStyleFigtree14W400
                                    .copyWith(color: AppColors.c595C53),
                              ),
                            ],
                          ),
                        ),

                        /// Teacher Name
                        Expanded(
                          flex: 3,
                          child: Text(
                            teacher['teachername']!,
                            style: TextFontStyle.textFontStyleFigtree14W400
                                .copyWith(color: AppColors.c595C53),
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





    //         Row(
    //           children: [
    //             Icon(
             
    //  Icons.menu_book_outlined,
    //               size: 20,
    //               color: AppColors.c595C53,
    //             ),
    //             SizedBox(width: 6.w),
    //             Text(
    //               'Mathematics',
    //               style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
    //                 color: AppColors.c595C53,
    //               ),
    //             ),
    //             UIHelper.horizontalSpace(30.sp),
    //             Expanded(
    //               child: Text(
    //                 'Mr. David Cohen',
    //                 style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
    //                   color: AppColors.c595C53,
    //                 ),
    //               ),
    //             ),
    //             InkWell(
    //               onTap: () {
    //                 showMenu(
    //                   context: context,
    //                   position: RelativeRect.fromLTRB(100, 100, 0, 0),
    //                   items: [
    //                     PopupMenuItem(
    //                       value: 'edit',
    //                       child: Text('View Details'),
    //                     ),
    //                     PopupMenuItem(
    //                       value: 'delete',
    //                       child: Text('Edit Subject'),
    //                     ),
    //                   ],
    //                 );
    //               },
    //               child: Icon(
    //                 Icons.more_vert,
    //                 size: 20,
    //                 color: AppColors.c000000,
    //               ),
    //             ),
    //           ],
    //         ),

            // UIHelper.verticalSpace(11.5.h),
            // Divider(color: AppColors.cF0F0F0, thickness: 2),
            // UIHelper.verticalSpace(11.5.h),
            // Row(
            //   children: [
            //     Icon(
            //       Icons.menu_book_outlined,
            //       size: 20,
            //       color: AppColors.c595C53,
            //     ),
            //     UIHelper.horizontalSpace(6.sp),
            //     Text(
            //       'Science',
            //       style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
            //         color: AppColors.c595C53,
            //       ),
            //     ),
            //     UIHelper.horizontalSpace(60.sp),
            //     Expanded(
            //       child: Text(
            //         'Ms. Sara Levy',
            //         style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
            //           color: AppColors.c595C53,
            //         ),
            //       ),
            //     ),

            //     InkWell(
            //       onTap: () {
            //         showMenu(
            //           context: context,
            //           position: RelativeRect.fromLTRB(100, 100, 0, 0),
            //           items: [
            //             PopupMenuItem(
            //               value: 'edit',
            //               child: Text('View Details'),
            //             ),
            //             PopupMenuItem(
            //               value: 'delete',
            //               child: Text('Edit Subject'),
            //             ),
            //           ],
            //         );
            //       },
            //       child: Icon(
            //         Icons.more_vert,
            //         size: 20,
            //         color: AppColors.c000000,
            //       ),
            //     ),
            //   ],
            // ),
            // UIHelper.verticalSpace(11.5.h),
            // Divider(color: AppColors.cF0F0F0, thickness: 2),
            // UIHelper.verticalSpace(11.5.h),
            // Row(
            //   children: [
            //     Icon(
            //       Icons.menu_book_outlined,
            //       size: 20,
            //       color: AppColors.c595C53,
            //     ),
            //     UIHelper.horizontalSpace(6.sp),
            //     Text(
            //       'English',
            //       style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
            //         color: AppColors.c595C53,
            //       ),
            //     ),
            //     UIHelper.horizontalSpace(70.sp),
            //     Expanded(
            //       child: Text(
            //         'Mr. David Cohen',
            //         style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
            //           color: AppColors.c595C53,
            //         ),
            //       ),
            //     ),

            //     InkWell(
            //       onTap: () {
            //         showMenu(
            //           context: context,
            //           position: RelativeRect.fromLTRB(100, 100, 0, 0),
            //           items: [
            //             PopupMenuItem(
            //               value: 'edit',
            //               child: Text('View Details'),
            //             ),
            //             PopupMenuItem(
            //               value: 'delete',
            //               child: Text('Edit Subject'),
            //             ),
            //           ],
            //         );
            //       },
            //       child: Icon(
            //         Icons.more_vert,
            //         size: 20,
            //         color: AppColors.c000000,
            //       ),
            //     ),
            //   ],
            // ),