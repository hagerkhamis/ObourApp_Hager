import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text; // اسم الزر
  final VoidCallback onPressed; // الوظيفة عند الضغط

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00AF6A), // اللون الافتراضي
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          elevation: 0,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontWeight: FontWeight.w700,
            fontSize: 19,
            height: 1.5,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
