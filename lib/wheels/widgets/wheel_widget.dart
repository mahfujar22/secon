import 'dart:async';
import 'dart:math' as m;
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/helpers/ui_helpers.dart';
import 'package:yanivash/wheels/widgets/wheel_setting_widget.dart';

import '../../constants/text_font_style.dart';
import '../../gen/colors.gen.dart';

class WheelWidget extends StatefulWidget {
  const WheelWidget({super.key});

  @override
  State<WheelWidget> createState() => _WheelWidgetState();
}

class _WheelWidgetState extends State<WheelWidget> {
  final StreamController<int> selectedStreamController =
      StreamController<int>.broadcast();

  String selectedName = "Spin to select!";
  int winnerIndex = 0;

  final List<String> items = [
    "Guy Hawkins",
    "Theresa Webb",
    "Jacob Jones",
    "Jane Cooper",
    "Cody Fisher",
    "Courtney Henry",
    "Ralph Edwards",
    "Jenny Wilson",
    "Daniel Cohen",
    "Cody Fisher",
    "Robert Fox",
    "Albert Flores",
  ];

  final List<Color> colors = [
    AppColors.cADA582,
    AppColors.c009A9A,
    AppColors.cE83A55,
    AppColors.cF6A000,
    AppColors.cB14191,
    AppColors.c83C8B8,
    AppColors.cDE97BD,
    AppColors.c009DD0,
    AppColors.cE73186,
    AppColors.cBCA700,
    AppColors.cF6A000,
    AppColors.c70C8DD,
  ];

  bool isSettingsOpen = false;

  @override
  void dispose() {
    selectedStreamController.close();
    super.dispose();
  }

  void spinWheel() {
    setState(() {
      selectedName = "Spinning...";
    });

    final random = m.Random();
    winnerIndex = random.nextInt(items.length);

    final spins = 6 + random.nextInt(4);
    final targetValue = winnerIndex + (spins * items.length);

    selectedStreamController.add(targetValue);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
         
            Row(
              children: [
                Icon(Icons.circle, color: AppColors.c3D3C36),
                UIHelper.horizontalSpace(6.w),
                Text(
                  'Wheel Topic - Gilboa Class',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(color: AppColors.c3D3C36, fontSize: 16.sp),
                ),
                Spacer(),
                InkWell(
                  onTap: () {
                    setState(() {
                      isSettingsOpen = !isSettingsOpen;
                    });
                  },
                  child: Container(
                    height: 32.h,
                    width: 52.w,
                    decoration: BoxDecoration(
                      color: AppColors.cFFFFFF,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: AppColors.cDFE3E8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(
                          Icons.settings_outlined,
                          size: 16.sp,
                          color: AppColors.c3D3C36,
                        ),
                        Icon(
                          isSettingsOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                          size: 16.sp,
                          color: AppColors.c3D3C36,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(16.h),
              Text(
              "Students (12)",
              style:TextFontStyle.textFontStyleFigtree14W400.copyWith(
                color: AppColors.c3D3C36,
              ),
            ),

            if (isSettingsOpen)
              WheelSettingWidget(),

            UIHelper.verticalSpace(16.h),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
              margin: EdgeInsets.symmetric(horizontal: 32.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.cFDC700, AppColors.allPrimaryColor],
                ),
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.allPrimaryColor.withValues(alpha:0.5),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Text(
                selectedName,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            UIHelper.verticalSpace(40.h),

            Container(
              height: 300.h,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  FortuneWheel(
                    selected: selectedStreamController.stream,
                    animateFirst: false,
                    duration: const Duration(seconds: 6),
                    rotationCount: 8,
                    onAnimationEnd: () {
                      setState(() {
                        selectedName = "${items[winnerIndex]} Selected!";
                      });
                    },
                    items: List.generate(items.length, (index) {
                      return FortuneItem(
                        style: FortuneItemStyle(
                          color: colors[index % colors.length],
                          borderColor: Colors.black12,
                          borderWidth: 2.w,
                          textStyle: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                color: Colors.black54,
                                blurRadius: 4,
                                offset: Offset(1, 1),
                              ),
                            ],
                          ),
                        ),
                        child: RotatedBox(
                          quarterTurns: 1,
                          child: Text(items[index]),
                        ),
                      );
                    }),
                  ),
                  Container(
                    width: 80.w,
                    height: 80.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [Colors.indigoAccent, Colors.indigo],
                      ),
                    ),
                    child: Icon(Icons.star, color: Colors.amber, size: 56.sp),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(16.h),
            CustomButton(onTap: spinWheel, name: 'Rotate'),
          ],
        ),
      ),
    );
  }
}

