import 'package:flutter/material.dart';
import 'package:flutter_application_1/Controllers/login_controller.dart';
import 'package:flutter_application_1/Controllers/navigation_controller.dart';
import 'package:flutter_application_1/Widgets/CustomButton.dart';
import 'package:flutter_application_1/Widgets/CustomInputField.dart';
import 'package:flutter_application_1/Widgets/CustomTextFieldSimple.dart';
import 'package:flutter_application_1/Widgets/customdrowdownsfield.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(loginProvider.notifier);
    final state = ref.watch(loginProvider);
    final nav = ref.read(navigationProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
     CustomInputField(
  label: "رقم الجوال",
  hintText: "(+966)",
  value: '',
  type: InputFieldType.phone,
  rightIcon: Image.asset("assets/Call.png", width: 24, height: 24),
  onChanged: (val) {},
),

      const SizedBox(height: 20),
           CustomInputField(
      label: "كلمه المرور",
      hintText: "******",
      value: '',
      type: InputFieldType.password,
      onChanged: (val) {},
    ),
              const SizedBox(height: 20),
                 CustomTextFieldSimple(
                label: "البريد الالكتروني",
                hintText: "example@.com",
                value: '',
                onChanged: (val) {},
              ),
              const SizedBox(height: 20),
        CustomInputField(
      label: "ارفع الصوره",
      hintText: "ادخل الصوره",
      value: '',
      type: InputFieldType.uploadImage,
      onChanged: (val) {
        print("Selected file: $val");
      },
    ),
  
              const SizedBox(height: 20),
                 Row(
                children: [
                  Expanded(
                    child: CustomDropdownField(
                      label: "الدور",
                      value: state.role,
                      items: const ["مستخدم", "ناقل"],
                      onChanged: controller.updateRole,
                    ),
                  ),
                  const SizedBox(width: 44),
                  Expanded(
                    child: CustomDropdownField(
                      label: "الحالة",
                      value: state.status,
                      items: const ["نشط", "غير نشط"],
                      onChanged: controller.updateStatus,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
Align(
  alignment: Alignment.center, // هنا الزر ييجي في النص
  child: CustomButton(
    text: "دخول للصفحه الرئيسية",
    onPressed: () => nav.goToHomePage(context),
  ),
),

            ],
          ),
        ),
      ),
    );
  }
}
