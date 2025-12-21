import 'package:flutter/material.dart';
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
      body: Column(
        children: [
          WheelWidget(),
        ],
      ),
    );
  }
}