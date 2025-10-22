import 'package:flutter/material.dart';

class CustomImageWidget extends StatelessWidget {
  final String imagePath;
  final BoxFit fit;
  final double width;
  final double height;

  const CustomImageWidget({
    Key? key,
    required this.imagePath,
    this.fit = BoxFit.cover,
    this.width = 100,
    this.height = 100,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: fit,
    );
  }
}
