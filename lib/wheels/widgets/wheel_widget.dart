import 'dart:async';
import 'dart:math' as m;
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/common/custom_button.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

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
    // "A",
    // "B",
    // "C",
    // "D",
    // "E",
    // "F",
    // "G",
    // "H",
    // "I",
    // "J",
    // "K",
    // "L",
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
    // Colors.orange.shade400,
    // Colors.brown.shade300,
    // Colors.teal.shade400,
    // Colors.red.shade400,
    // Colors.orange.shade300,
    // Colors.purple.shade400,
    // Colors.teal.shade200,
    // Colors.blue.shade300,
    // Colors.pink.shade300,
    // Colors.green.shade400,
    // Colors.orange.shade600,
    // Colors.cyan.shade300,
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
      margin: EdgeInsets.all(16.w),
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
                  'Wheel Topic -Gilboa Class',
                  style: TextFontStyle.textFontStyleFigtreeMedium14W500
                      .copyWith(color: AppColors.c3D3C36, fontSize: 16.sp),
                ),
                UIHelper.horizontalSpace(6.w),
              ],
            ),


            UIHelper.verticalSpace(40.h),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
              margin: EdgeInsets.symmetric(horizontal: 32.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange.shade600, Colors.orange.shade400],
                ),
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.5),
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
                  Positioned(
                    top: 0,
                    child: Container(
                      width: 60.w,
                      height: 80.h,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.redAccent, Colors.orange],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(30.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(Icons.star, color: Colors.amber, size: 40.sp),
                    ),
                  ),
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
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Type : ',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(color: AppColors.c3D3C36, fontSize: 16.sp),
                  ),
                  TextSpan(
                    text: 'Students of Class',
                    style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                      color: AppColors.c595C53,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(8.h),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Students : ',
                    style: TextFontStyle.textFontStyleFigtreeMedium14W500
                        .copyWith(color: AppColors.c3D3C36, fontSize: 16.sp),
                  ),
                  TextSpan(
                    text: '12',
                    style: TextFontStyle.textFontStyleFigtree14W400.copyWith(
                      color: AppColors.c595C53,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            ),

            UIHelper.verticalSpace(16.h),
            CustomButton(onTap: spinWheel, name: 'Rotate'),
            UIHelper.verticalSpace(16.h),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onTap: () {},
                    name: 'Reset',
                    bgColor: AppColors.cFFFFFF,
                    borderColor: AppColors.cC4CDD5,textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                      color: AppColors.c2E3227,
                      
                    ),
                  ),
                ),
                 UIHelper.horizontalSpace(16.h),
                Expanded(
                  child: CustomButton(
                    onTap: () {},
                    name: 'Remove List',
                    bgColor: AppColors.cFFFFFF,
                    borderColor: AppColors.cC4CDD5,textStyle: TextFontStyle.textFontStyleFigtreeMedium14W500.copyWith(
                      color: AppColors.c2E3227,
                      
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
