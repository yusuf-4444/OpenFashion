import 'package:flutter/material.dart';

class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({
    super.key,
    required this.text,
    this.color,
    this.overflow,
    this.fontSize,
    this.letterSpacing,
    this.fontWeight,
  });

  final String text;
  final Color? color;
  final TextOverflow? overflow;
  final double? fontSize;
  final double? letterSpacing;
  final FontWeight? fontWeight;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: fontWeight,
        fontSize: fontSize,
        letterSpacing: letterSpacing,
        color: color,
        overflow: overflow,
      ),
    );
  }
}
