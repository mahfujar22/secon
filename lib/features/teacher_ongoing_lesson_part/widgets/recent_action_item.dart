import 'package:flutter/material.dart';

class RecentActionItem extends StatelessWidget {
  final String title;
  final String points;
  final Color? pointsColor;
  final TextStyle? titleStyle;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const RecentActionItem({
    super.key,
    required this.title,
    required this.points,
    this.pointsColor,
    this.titleStyle,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: padding ?? const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: titleStyle ??
                  const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Text(
              points,
              style: TextStyle(
                color: pointsColor ?? Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
