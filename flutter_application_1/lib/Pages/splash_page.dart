import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pages/page2.dart';
import 'package:flutter_application_1/Widgets/CenteralLoginSection.dart';
import 'package:flutter_application_1/Widgets/CustomImagewidget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/Controllers/splash_controller.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFinished = ref.watch(splashProvider);

    // لو انتهت المدة نروح للصفحة التالية
    if (isFinished) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Page2()),
        );
      });
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFEF8F8),
      body: Stack(
        children: [
          // بدل TopGreenImage استخدمنا CustomImageWidget مع الصورة العلوية
          const Positioned(
            top: 0,
            left: 0,
            child: CustomImageWidget(
              imagePath: 'assets/pic1.png',
              width: 160,
              height: 170,
            ),
          ),
          // ودجت اللوجو مع البار الأخضر
          const CenterLogoSection(),
        ],
      ),
    );
  }
}
