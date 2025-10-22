import 'package:flutter/material.dart';

class WaitHeader extends StatelessWidget {
  final double screenHeight;
  final double screenWidth;

  const WaitHeader({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          width: screenWidth,
          height: screenHeight / 3,
          child: Image.asset(
            'assets/pic8.png',
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/pic7.png',
                  width: 220,
                  height: 70,
                ),
                const SizedBox(height: 10),
                const Text(
                  'أهلا بك في عبور',
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontWeight: FontWeight.w700,
                    fontSize: 30,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "انضم الينا الان واختر دورك واستمتع بتجربه تسوق ممتعه",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
