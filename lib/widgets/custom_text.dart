
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String value;
  final double size;
  final Color color;
  const CustomText({super.key, required this.value, required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      value,
      style:TextStyle(
        fontSize: size,
        fontWeight: FontWeight.bold,
        color: color
      ) ,);
  }
}
