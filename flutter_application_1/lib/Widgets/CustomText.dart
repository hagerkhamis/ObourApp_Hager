import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final TextAlign textAlign;
  final double height;

  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 13,
    this.fontWeight = FontWeight.w500,
    this.color = const Color(0xFF898A8D),
    this.textAlign = TextAlign.center,
    this.height = 1.2,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontFamily: 'Tajawal',
        fontWeight: fontWeight,
        fontSize: fontSize,
        height: height,
        color: color,
      ),
    );
  }
}
