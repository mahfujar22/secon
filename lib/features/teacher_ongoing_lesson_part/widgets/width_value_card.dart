import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // যদি ব্যবহার করো

class WideValueCard extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback? onTap; 

  const WideValueCard({
    Key? key,
    required this.title,
    required this.color,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 10.h),
        height: 66.h,
        width: 303.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14.r), 
        ),
        child: Text(
          '$title\nTap to add +10 points',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16, 
          ),
        ),
      ),
    );
  }
}