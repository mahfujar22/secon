import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/settings/presentation/class_overview/class_overview_tab.dart';
import 'package:yanivash/features/settings/presentation/general_settings/general_settings.dart';

import 'package:yanivash/features/settings/presentation/invites_request/invites_request.dart';
import 'package:yanivash/features/settings/presentation/subject_teachers/subject_teachers.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget buildTab(String title, IconData icon, int index) {
    bool isSelected = _tabController.index == index;
    return Tab(
      child: TabContaineWidget(
        title: title,
        icon: Icon(icon, size: 18.sp, color: AppColors.c3D3C36),

        isSelected: isSelected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Class Setting",
          style: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
            color: AppColors.c2E3227,
            fontSize: 18.sp,
          ),
        ),
        backgroundColor: AppColors.cFFFFFF,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60.h),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              indicatorColor: Colors.transparent,
              tabs: [
                buildTab("Class Overview", Icons.home_outlined, 0),
                buildTab("Subjects & Teachers", Icons.book_online, 1),
                buildTab("Invites & Requests", Icons.email_outlined, 2),
                buildTab("General Settings", Icons.settings_outlined, 3),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [ClassOverviewTab(), SubjectTeachers(), InvitesRequest(),GeneralSettings()],
      ),
    );
  }
}

class TabContaineWidget extends StatelessWidget {
  final String title;
  final Widget icon;
  final double? height;
  final double? width;
  final double? borderRadius;
  final bool isSelected;

  const TabContaineWidget({
    super.key,
    required this.title,
    required this.icon,
    this.height,
    this.width,
    this.borderRadius,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 140.w,
      height: height ?? 40.h,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.cF0F0F0 : AppColors.cFFFFFF,
        borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
        border: Border.all(color: AppColors.cDFE3E8),
      ),
      child: FittedBox(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            SizedBox(width: 6.w),
            Text(
              title,
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c000000,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
