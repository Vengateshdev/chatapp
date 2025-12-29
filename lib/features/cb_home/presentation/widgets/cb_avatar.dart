import 'package:vengatchatapp/core/constant/textstyle.dart';
import 'package:flutter/material.dart';

class CBAvater extends StatelessWidget {
  final double width;
  final double height;
  final String value;
  final Gradient gradient;
  const CBAvater(
      {super.key,
      required this.width,
      required this.height,
      required this.value,
      required this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(shape: BoxShape.circle, gradient: gradient),
        child: Center(
            child: Text(
          value.toUpperCase(),
          style: cb14fw600(clr: Theme.of(context).colorScheme.onPrimary),
        )));
  }
}
