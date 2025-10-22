import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pages/wait_screen.dart';
import 'package:flutter_application_1/Widgets/CustomButton.dart';
import 'package:flutter_application_1/Widgets/CustomImagewidget.dart';
import 'package:flutter_application_1/Widgets/CustomOtpField.dart';
import 'package:flutter_application_1/Widgets/CustomText.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/Widgets/CustomHeader.dart';

class SendCodePage extends ConsumerStatefulWidget {
  const SendCodePage({super.key});

  @override
  ConsumerState<SendCodePage> createState() => _SendCodePageState();
}

class _SendCodePageState extends ConsumerState<SendCodePage> {
  final List<TextEditingController> _otpControllers =
      List.generate(4, (_) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            SizedBox(
              width: screenWidth,
              height: screenHeight / 2,
              child: CustomImageWidget(
                imagePath: 'assets/pic6.png',
                fit: BoxFit.cover,
              ),
            ),
            CustomHeader(
              backgroundImage: 'assets/pic6.png',
              logoImage: 'assets/pic7.png',
              title: 'أهلا بك في عبور',
              subtitle: 'انضم الينا الآن واستمتع بتجربة تسوق ممتعة',
              topPadding: 100,
            ),
            // صندوق OTP
            Center(
              child: Container(
                margin: EdgeInsets.only(top: screenHeight / 2 - 135),
                width: 340,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CustomText(
                      text: 'التحقق من OTP',
                      fontSize: 26,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF00AF6A),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    const SizedBox(
                      width: 284,
                      child: CustomText(
                        text: 'تحقّق من بريدك الإلكتروني لاستخدام رمز التحقق',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0x80000000),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 72),
                    CustomOtpFields(controllers: _otpControllers),
                    const SizedBox(height: 8),
                    RichText(
  textAlign: TextAlign.center,
  text: TextSpan(
    style: const TextStyle(
      fontFamily: 'Tajawal',
      fontWeight: FontWeight.w500,
      fontSize: 14,
      color: Color(0xFF898A8D),
    ),
    children: [
      const TextSpan(text: 'لم تستلم الرمز؟ اطلب رمزًا آخر من '),
      TextSpan(
        text: 'هنا',
        style: const TextStyle(
          color: Color(0xFF34A853), 
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  ),
),

                    const SizedBox(height: 30),
                   CustomButton(
  text: 'متابعه',
  onPressed: () {
    final otpCode = _otpControllers.map((c) => c.text).join();
    if (otpCode.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'من فضلك أدخل رمز التحقق كاملًا',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black),
          ),
          backgroundColor: Colors.white,
        ),
      );
    } else {
      // هنا الانتقال لصفحة SignupScreen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const WaitScreen(),
        ),
      );
    }
  },
),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
