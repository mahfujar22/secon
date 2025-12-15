import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/features/settings/presentation/class_overview/widgets/class_summary_widgets.dart';
import 'package:yanivash/features/settings/presentation/class_overview/widgets/home_room_widget.dart';
import 'package:yanivash/features/settings/presentation/class_overview/widgets/secret_code_widget.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

class ClassOverviewTab extends StatelessWidget {
  const ClassOverviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
       SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // UIHelper.verticalSpace(20.h),
                  ClassSummaryWidgets(),
                  UIHelper.verticalSpace(20.h),
                  SecretCodeWidget(),
                  UIHelper.verticalSpace(20.h),
                  HomeRoomWidget(),
                ],
              ),
            ),
    
       ),
      
    );
  }
}