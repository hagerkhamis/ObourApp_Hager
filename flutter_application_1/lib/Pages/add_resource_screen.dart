import 'package:flutter/material.dart';
import 'package:flutter_application_1/Controllers/login_controller.dart';
import 'package:flutter_application_1/Controllers/navigation_controller.dart';
import 'package:flutter_application_1/Pages/forget_password_screen.dart';
import 'package:flutter_application_1/Widgets/CustomDrowdownsField.dart';
import 'package:flutter_application_1/Widgets/CustomInputField.dart';
import 'package:flutter_application_1/Widgets/CustomTextFieldSimple.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddResourceScreen extends ConsumerWidget {
  const AddResourceScreen({super.key});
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
                label: "اسم المؤسسة",
                hintText: "ادخل اسم المؤسسة",
                value: '',
                onChanged: controller.updateInstitutionName,
              ),
              const SizedBox(height: 14),
                  CustomInputField(
  label: "رقم الجوال",
  hintText: "(+966)",
  value: '',
  type: InputFieldType.phone,
  rightIcon: Image.asset("assets/Call.png", width: 24, height: 24),
  onChanged: (val) {},
),
              const SizedBox(height: 14),
              CustomDropdownField(
                label: "اختيار مستخدم موجود",
                value: state.email,
                items: const ["محمد", "أحمد", "سارة"],
                onChanged: controller.updateEmail,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: CustomDropdownField(
                      label: "اسم المورد",
                      value: state.resourceName,
                      items: const ["نشط", "غير نشط"],
                      onChanged: controller.updateResourceName,
                    ),
                  ),
                  const SizedBox(width: 44),
                  Expanded(
                    child: CustomDropdownField(
                      label: "نوع المورد",
                      value: state.resourceType,
                      items: const ["جماعى", "فرد"],
                      onChanged: controller.updateResourceType,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              CustomTextFieldSimple(
                label: "رقم الهوية",
                hintText: "اكتب رقم الهوية",
                value: state.idNumber,
                keyboardType: TextInputType.number,
                onChanged: controller.updateIdNumber,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: CustomDropdownField(
                      label: "العنوان",
                      value: state.address,
                      items: const ["عنوان1", "عنوان2"],
                      onChanged: controller.updateAddress,
                    ),
                  ),
                  const SizedBox(width: 44),
                  Expanded(
                    child: CustomDropdownField(
                      label: "المنطقة",
                      value: state.region,
                      items: const ["الرياض", "جدة", "مكة"],
                      onChanged: controller.updateRegion,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: CustomDropdownField(
                      label: "الحالة",
                      value: state.status,
                      items: const ["نشط", "غير نشط"],
                      onChanged: controller.updateStatus,
                    ),
                  ),
                  const SizedBox(width: 44),
                  Expanded(
                    child: CustomDropdownField(
                      label: "نوع الكيان",
                      value: state.role,
                      items: const ["جماعى", "فرد"],
                      onChanged: controller.updateRole,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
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
