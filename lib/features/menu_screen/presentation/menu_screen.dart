import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/menu_screen/presentation/widgets/menu_screen_widget.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: SizedBox(
        height: 812,
        child: Drawer(
          width: 310.w,

          backgroundColor: Colors.transparent,
          child: Container(
            margin: EdgeInsets.fromLTRB(10.w, 50.h, 10.w, 20.h),
            decoration: BoxDecoration(
              color: AppColors.cFFFFFF,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.all(16.sp),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: IconButton(
                          icon: Icon(Icons.close, size: 24.sp),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      Row(
                        children: [
                          SizedBox(
                            height: 56.h,
                            width: 56.w,
                            child: CircleAvatar(
                              radius: 30.r,
                              backgroundImage: NetworkImage(''),
                            ),
                          ),
                          UIHelper.horizontalSpace(12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Jenny Wilson",
                                  style: TextFontStyle
                                      .textFontStyleFigtreeMedium14W500
                                      .copyWith(
                                        fontSize: 20.sp,
                                        color: AppColors.c3D3C36,
                                      ),
                                ),
                                Text(
                                  "jennywilson@gmail.com",
                                  style: TextFontStyle
                                      .textFontStyleFigtree14W400
                                      .copyWith(
                                        fontSize: 12.sp,
                                        color: AppColors.c595C53,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      MenuScreenWidget(
                        icon: Icons.person_pin_circle_outlined,
                        title: "Edit Profile",
                        onTap: () {
                          NavigationService.navigateTo(Routes.EditProfile);
                        },
                      ),
                      Divider(color: AppColors.cF0F0F0, thickness: 2),
                      MenuScreenWidget(
                        icon: Icons.settings_outlined,
                        title: "Class Settings",
                        onTap: () {
                          NavigationService.navigateTo(Routes.settingscreen);
                        },
                      ),
                      Divider(color: AppColors.cF0F0F0, thickness: 2),
                      MenuScreenWidget(
                        icon: Icons.privacy_tip_outlined,
                        title: "Privacy policy",
                        onTap: () {
                          NavigationService.navigateTo(Routes.PrivacyPolicy);
                        },
                      ),
                      Divider(color: AppColors.cF0F0F0, thickness: 2),
                      MenuScreenWidget(
                        icon: Icons.description_outlined,
                        title: "Terms & Conditions",
                        onTap: () {
                          NavigationService.navigateTo(Routes.TermsConditions);
                        },
                      ),
                      Divider(color: AppColors.cF0F0F0, thickness: 2),
                      MenuScreenWidget(
                        icon: Icons.lock_outline,
                        title: "Change Password",
                        onTap: () {
                          NavigationService.navigateTo(Routes.ChangePassword);
                        },
                      ),
                      Divider(color: AppColors.cF0F0F0, thickness: 2),
                      MenuScreenWidget(
                        icon: Icons.logout,
                        title: "Log Out",
                        onTap: () {
                          NavigationService.navigateAndClearStack(
                            Routes.logInScreen,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
