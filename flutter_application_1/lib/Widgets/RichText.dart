import 'package:flutter/material.dart';

class CustomRichText extends StatelessWidget {
  final String normalText;
  final String highlightedText;
  final Color highlightColor;
  final String lineImage;

  const CustomRichText({
    super.key,
    required this.normalText,
    required this.highlightedText,
    this.highlightColor = const Color(0xFF34A853),
    required this.lineImage,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(
              fontFamily: 'Tajawal',
              fontWeight: FontWeight.w700,
              fontSize: 32,
              height: 1.0,
              color: Colors.black,
            ),
            children: [
              TextSpan(text: normalText),
              TextSpan(
                text: highlightedText,
                style: TextStyle(color: highlightColor),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: -18,
          right: 115,
          child: Image.asset(
            lineImage,
            width: 78.36,
            height: 10.65,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}
