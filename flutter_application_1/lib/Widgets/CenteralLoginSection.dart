import 'package:flutter/material.dart';

class CenterLogoSection extends StatelessWidget {
  const CenterLogoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // الصورة الثانية في الخلفية
          Positioned(
            bottom: 0,
            child: Image.asset(
              'assets/pic3.png',
              width: 284,
              height: 45,
              fit: BoxFit.cover,
            ),
          ),
          // الصورة الأولى فوقها مع تأثير شفاف
          Transform.translate(
            offset: const Offset(0, -2), // تحريك للأعلى عشان يتراكب على الصورة الثانية
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                Colors.white.withOpacity(0.1),
                BlendMode.srcATop,
              ),
              child: Image.asset(
                'assets/pic2.png',
                width: 286,
                height: 89,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
