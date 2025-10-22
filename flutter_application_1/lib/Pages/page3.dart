import 'package:flutter/material.dart';
import 'package:flutter_application_1/Widgets/CustomButton.dart';
import 'package:flutter_application_1/Widgets/CustomImagewidget.dart';
import 'package:flutter_application_1/Widgets/CustomText.dart';
import 'package:flutter_application_1/Widgets/RichText.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/Controllers/navigation_controller.dart';


class Page3 extends ConsumerWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigation = ref.read(navigationProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFEF8F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // الصورة الرئيسية
              const CustomImageWidget(
                imagePath: 'assets/pic5.png',
                width: 500,
                height: 370,
              ),
              const SizedBox(height: 12),

              // النص الرئيسي مع التمييز
              const CustomRichText(
                normalText: 'تسوق الحين وتوصيل\nطلبك ',
                highlightedText: 'علينا',
                lineImage: 'assets/Line 2.png',
                highlightColor: Color(0xFF34A853),
              ),
              const SizedBox(height: 30),

              // النص الفرعي
              const CustomText(
                text:
                    'يا هلا فيك! انضم الينا الآن واستمتع بتجربة تسوق\nممتعة وسهلة عبر تطبيقنا',
              ),
              const SizedBox(height: 30),

              // زر البداية
              CustomButton(
                text: 'ابدأ الآن',
                onPressed: () => navigation.goToLoginScreen(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
