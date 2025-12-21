import 'dart:async';
import 'dart:math' as m;
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yanivash/helpers/ui_helpers.dart';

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
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "G",
    "H",
    "I",
    "J",
    "K",
    "L",
  ];

  final List<Color> colors = [
    Colors.orange.shade400,
    Colors.brown.shade300,
    Colors.teal.shade400,
    Colors.red.shade400,
    Colors.orange.shade300,
    Colors.purple.shade400,
    Colors.teal.shade200,
    Colors.blue.shade300,
    Colors.pink.shade300,
    Colors.green.shade400,
    Colors.orange.shade600,
    Colors.cyan.shade300,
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
      child: Column(
        children: [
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

          Padding(
            padding: EdgeInsets.all(32.r),
            child: ElevatedButton(
              onPressed: spinWheel,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade700,
                padding: EdgeInsets.symmetric(horizontal: 60.w, vertical: 20.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                elevation: 8,
              ),
              child: Text(
                "SPIN THE WHEEL",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
