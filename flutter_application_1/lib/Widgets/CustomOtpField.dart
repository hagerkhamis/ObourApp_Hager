import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomOtpFields extends StatelessWidget {
  final List<TextEditingController> controllers;
  final int length;
  final double fieldWidth;
  final double fieldHeight;
  final Color borderColor;

  const CustomOtpFields({
    super.key,
    required this.controllers,
    this.length = 4,
    this.fieldWidth = 61.625,
    this.fieldHeight = 58,
    this.borderColor = const Color(0xFF00AF6A),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(length, (index) {
        return SizedBox(
          width: fieldWidth,
          height: fieldHeight,
          child: TextField(
            controller: controllers[index],
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              LengthLimitingTextInputFormatter(1),
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              contentPadding: EdgeInsets.zero,
              enabledBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(color: borderColor, width: 2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(color: borderColor, width: 2),
              ),
            ),
          ),
        );
      }),
    );
  }
}
