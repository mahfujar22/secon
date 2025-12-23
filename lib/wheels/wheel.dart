import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import 'package:yanivash/wheels/widgets/recent_actions_widgets.dart';
import 'package:yanivash/wheels/widgets/wheel_widget.dart';

class Wheel extends StatefulWidget {
  const Wheel({super.key});

  @override
  State<Wheel> createState() => _WheelState();
}

class _WheelState extends State<Wheel> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              WheelWidget(),
              UIHelper.verticalSpace(20.h),
              RecentActionsWidgets(),
            ],
          ),
        ),
      ),
    );
  }
}
