import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/home/presentation/widgets/drop_down_widgets.dart';
import 'package:yanivash/constants/text_font_style.dart';
import 'package:yanivash/features/home/presentation/widgets/create_new_class_widget.dart';
import 'package:yanivash/features/home/presentation/widgets/class_name_widget.dart';
import 'package:yanivash/features/home/presentation/widgets/menu_screen/menu_screen.dart';
import 'package:yanivash/gen/colors.gen.dart';
import 'package:yanivash/helpers/all_routes.dart';
import 'package:yanivash/helpers/navigation_service.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.cFFFFFF,
        shadowColor: AppColors.c000000,
        elevation: 0.5,
        toolbarHeight: 80.sp,
        leading: Padding(
          padding:  EdgeInsets.fromLTRB(20.w, 0.h, 8.w, 8.h),
          child: Container(height: 30.h, width: 20.w, child: Placeholder()),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Derech Erets',
              style: TextFontStyle.textFontStyleFigtreeBold24W600.copyWith(
                color: AppColors.c2E3227,
              ),
            ),
            Text(
              'Technion Israel Institute of Tec...',
              style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c595C53,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),

        actions: [
          Icon(Icons.notifications_none_outlined, size: 30.sp),
          Builder(
            builder: (context) => IconButton(
              icon:  Icon(Icons.menu_outlined, size: 30.sp),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(17.sp),
              Text(
                'Select Class',
                style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                  color: AppColors.c000000,
                ),
              ),
              DropDownWidgets(),
              UIHelper.verticalSpace(16.h),
              ClassNameWidget(
                onTap: () {
                  NavigationService.navigateTo(Routes.settingscreen);
                },
              ),
              UIHelper.verticalSpace(16.h),
              CreateNewClassWidget(),
            ],
          ),
        ),
      ),
     endDrawer: MenuScreen(),
    );
  }
}



