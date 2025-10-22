import 'package:flutter/material.dart';
import 'package:flutter_application_1/Widgets/CustomButton.dart';
import 'package:flutter_application_1/Widgets/CustomHeader.dart';
import 'package:flutter_application_1/Widgets/CustomInputField.dart';
import 'package:flutter_application_1/Widgets/CustomText.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';


import 'package:flutter_application_1/Controllers/login_controller.dart';
import 'package:flutter_application_1/Controllers/navigation_controller.dart';

final passwordVisibilityProvider = StateProvider<bool>((ref) => false);

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loginController = ref.read(loginProvider.notifier);
    final navigation = ref.read(navigationProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomHeader(
              backgroundImage: 'assets/pic6.png',
              logoImage: 'assets/pic7.png',
              title: 'أهلا بك في عبور',
              subtitle: 'انضم الينا الآن واستمتع بتجربة تسوق ممتعة',
            ),

            Transform.translate(
              offset: const Offset(0, -135),
              child: Container(
                width: 340,
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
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
                  children: [
                       CustomInputField(
                     label: "رقم الجوال",
                     hintText: "(+966)",
                     value: '',
                     type: InputFieldType.phone,
                    rightIcon: Image.asset("assets/Call.png", width: 24, height: 24),
                    onChanged: (val) {},
              ),
                    const SizedBox(height: 18),
                     CustomInputField(
                           label: "كلمه المرور",
                            hintText: "******",
                            value: '',
                             type: InputFieldType.password,
                           onChanged: (val) {},
                       ),
                      
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () => navigation.goToForgetPasswordPage(context),
                      child: const Align(
                        alignment: Alignment.centerLeft,
                        child: CustomText(
                              text: 'هل نسيت كلمة المرور؟',
                               color: Colors.red,
                               fontWeight: FontWeight.bold, // لو عايزة الخط يكون سميك
                               fontSize: 16, // لو عايزة تكبر الخط
                           ),


                      ),
                    ),
                    const SizedBox(height: 34),

                    // زر تسجيل الدخول
                    CustomButton(
                      text: 'تسجيل الدخول',
                      onPressed: () => loginController.login(context),
                    ),
                    const SizedBox(height: 15),
                    GestureDetector(
                      onTap: () => navigation.goToRegister(context),
                      child: RichText(
  textAlign: TextAlign.center,
  text: const TextSpan(
    style: TextStyle(
      fontFamily: 'Tajawal',
      fontWeight: FontWeight.w500,
      fontSize: 13,
      color: Color(0xFF898A8D),
    ),
    children: [
      TextSpan(text: 'ليس لديك حساب؟ '),
      TextSpan(
        text: 'إنشاء حساب جديد',
        style: TextStyle(
          color: Color(0xFF34A853),
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  ),
),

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
