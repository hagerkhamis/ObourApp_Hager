import 'package:flutter/material.dart';
import 'package:flutter_application_1/Controllers/navigation_controller.dart';
import 'package:flutter_application_1/Widgets/CustomButton.dart';
import 'package:flutter_application_1/Widgets/CustomTextFieldSimple.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final navigation = ref.read(navigationProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // خلفية الصورة
          SizedBox(
            width: screenWidth,
            height: screenHeight / 2,
            child: Image.asset(
              'assets/pic6.png',
              fit: BoxFit.cover,
            ),
          ),

          // الهيدر (لوجو ونص)
          IgnorePointer(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/pic7.png',
                      width: 251,
                      height: 78,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'أهلا بك في عبور',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontWeight: FontWeight.w700,
                        fontSize: 32,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'انضم الينا الآن واستمتع بتجربة تسوق ممتعة',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // كارد الإدخال
          Positioned(
            top: screenHeight / 2 - 135,
            left: (screenWidth - 340) / 2,
            child: Column(
              children: [
                Container(
                  width: 340,
                  padding:
                      const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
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
                      const Text(
                        '!إنشاء حساب',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w500,
                          fontSize: 26,
                          color: Color(0xFF00AF6A),
                        ),
                      ),
                      const SizedBox(height: 25),

                      // الحقول باستخدام CustomTextField
                      CustomTextFieldSimple(
                        label: 'الاسم بالكامل',
                        hintText: 'ادخل الاسم',
                        value: _nameController.text,
                        onChanged: (val) => _nameController.text = val,
                      ),
                      const SizedBox(height: 18),
                      CustomTextFieldSimple(
                        label: 'اسم المستخدم',
                        hintText: 'ادخل اسم المستخدم',
                        value: _usernameController.text,
                        onChanged: (val) => _usernameController.text = val,
                      ),
                      const SizedBox(height: 18),
                      CustomTextFieldSimple(
                        label: 'العنوان',
                        hintText: 'ادخل العنوان',
                        value: _addressController.text,
                        onChanged: (val) => _addressController.text = val,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 38),

                // زر المتابعة باستخدام CustomButton
                CustomButton(
                  text: 'متابعة',
                  onPressed: () {
                    final name = _nameController.text.trim();
                    final username = _usernameController.text.trim();
                    final address = _addressController.text.trim();

                    if (name.isEmpty || username.isEmpty || address.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('من فضلك املأ جميع الحقول'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    print('🔹 Register pressed!');
                    print('Name: $name, Username: $username, Address: $address');

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('تم إنشاء الحساب بنجاح'),
                        backgroundColor: Colors.green,
                      ),
                    );

                  navigation.goToHomePage(context);

                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
