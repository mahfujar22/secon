import 'package:flutter/material.dart';

class CustomTabItem extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback? onTap;

  final Color activeBackgroundColor;
  final Color inactiveBackgroundColor;
  final Color activeTextColor;
  final Color inactiveTextColor;
  final Color borderColor;

  final EdgeInsets padding;
  final double borderRadius;
  final double fontSize;

  const CustomTabItem({
    super.key,
    required this.title,
    required this.isActive,
    this.onTap,
    this.activeBackgroundColor = Colors.orange,
    this.inactiveBackgroundColor = Colors.white,
    this.activeTextColor = Colors.white,
    this.inactiveTextColor = Colors.black,
    this.borderColor = Colors.grey,
    this.padding =
        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    this.borderRadius = 20,
    this.fontSize = 13,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: padding,
        decoration: BoxDecoration(
          color: isActive
              ? activeBackgroundColor
              : inactiveBackgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: borderColor),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? activeTextColor : inactiveTextColor,
            fontSize: fontSize,
            fontWeight:
                isActive ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
