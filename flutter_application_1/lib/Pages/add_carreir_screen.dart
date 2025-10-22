import 'package:flutter/material.dart';
import 'package:flutter_application_1/Widgets/CustomButton.dart';
import 'package:flutter_application_1/Widgets/CustomDrowdownsField.dart';
import 'package:flutter_application_1/Widgets/CustomInputField.dart';
import 'package:flutter_application_1/Widgets/CustomTextFieldSimple.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/Controllers/login_controller.dart';
import 'package:flutter_application_1/Controllers/navigation_controller.dart';

class AddCarrierScreens extends ConsumerWidget {
  const AddCarrierScreens({super.key});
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
              CustomTextFieldSimple(
                label: "اختيار مستخدم موجود",
                hintText: "بدون اختيار",
                value: state.selectedUser,
                onChanged: controller.updateSelectedUser,
              ),
              const SizedBox(height: 16),
                   CustomInputField(
                     label: "رقم الجوال",
                     hintText: "(+966)",
                     value: '',
                     type: InputFieldType.phone,
                    rightIcon: Image.asset("assets/Call.png", width: 24, height: 24),
                    onChanged: (val) {},
              ),
              const SizedBox(height: 16),
              CustomTextFieldSimple(
                label: "اسم الناقل",
                hintText: "ادخل اسم الناقل",
                value: state.idNumber,
                onChanged: controller.updateIdNumber,
              ),
              CustomDropdownField(
                label: "نوع الناقل",
                hint: "ادخل نوع الناقل",
                value: state.selectedUser,
                items: const ["جماعى", "فرد"],
                onChanged: controller.updateSelectedUser,
              ),
              const SizedBox(height: 16),
              CustomTextFieldSimple(
                label: "رقم الهويه",
                hintText: "ادخل رقم الهويه",
                value: state.selectedUser,
                onChanged: controller.updateSelectedUser,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomDropdownField(
                      label: "العنوان",
                      value: state.role,
                      items: const ["نشط", "غير نشط"],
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
              const SizedBox(height: 16),
              CustomDropdownField(
                label: "المناطق المخدومه",
                hint: "ادخل المنطقه المخدومه",
                value: state.selectedUser,
                items: const ["السويس", "مصر"],
                onChanged: controller.updateSelectedUser,
              ),
              const SizedBox(height: 22),

             Align(
  alignment: Alignment.center, 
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
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: const Center(child: Text('مرحبًا بك في الصفحة الرئيسية')),
    );
  }
}
