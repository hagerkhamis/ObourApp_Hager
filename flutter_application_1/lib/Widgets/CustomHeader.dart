import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget {
  final String backgroundImage;
  final String logoImage;
  final String title;
  final String subtitle;
  final double topPadding; // إضافة topPadding

 CustomHeader({
    super.key,
    required this.backgroundImage,
    required this.logoImage,
    required this.title,
    required this.subtitle,
    this.topPadding = 70, 
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        SizedBox(
          width: screenWidth,
          height: screenHeight / 2,
          child: Image.asset(
            backgroundImage,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: topPadding,
          left: 0,
          right: 0,
          child: Column(
            children: [
              Image.asset(logoImage, width: 251, height: 78),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontWeight: FontWeight.w700,
                  fontSize: 32,
                  color: Colors.white,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
