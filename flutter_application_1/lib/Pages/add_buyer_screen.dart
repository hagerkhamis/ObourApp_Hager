import 'package:flutter/material.dart';
import 'package:flutter_application_1/Widgets/CustomButton.dart';
import 'package:flutter_application_1/Widgets/CustomDrowdownsField.dart';
import 'package:flutter_application_1/Widgets/CustomTextFieldSimple.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/Controllers/login_controller.dart';
import 'package:flutter_application_1/Controllers/navigation_controller.dart';
class AddBuyerScreen extends ConsumerWidget {
  const AddBuyerScreen({super.key});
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
                label: "اسم المشترى",
                hintText: "ادخل اسم المشتري",
                value: '',
                onChanged: (val) {},
              ),
              const SizedBox(height: 20),
              CustomTextFieldSimple(
                label: "رقم الجوال",
                hintText: "(+966)",
                value: '',
                keyboardType: TextInputType.number,
                onChanged: controller.updatePhone,
              ),
              const SizedBox(height: 20),
             CustomDropdownField(
  label: "اختيار مستخدم موجود",
  hint: "بدون اختيار",
  value: state.selectedUser,
  items: const ["محمد", "أحمد", "سارة"],
  onChanged: controller.updateSelectedUser,
),
              const SizedBox(height: 20),
              CustomDropdownField(
  label: "المنطقة",
  hint: "اختر المنطقة",
  value: state.selectedUser,
  items: const ["شبين", "مصر", "مكة"],
  onChanged: controller.updateSelectedUser,
),
              const SizedBox(height: 20),
               CustomTextFieldSimple(
                label: "العنوان ",
                hintText: "اكتب عنوانك",
                value: '',
                onChanged: (val) {},
              ),
              const SizedBox(height: 20),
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
                      items: const ["جماعي", "فرد"],
                      onChanged: controller.updateRole,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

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
