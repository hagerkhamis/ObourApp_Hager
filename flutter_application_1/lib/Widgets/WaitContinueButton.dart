import 'package:flutter/material.dart';
import 'package:flutter_application_1/Controllers/navigation_controller.dart';
import 'package:flutter_application_1/Controllers/login_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class WaitContinueButton extends ConsumerWidget {
  const WaitContinueButton({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigation = ref.read(navigationProvider);
    final state = ref.watch(loginProvider);

    void handleNavigation() {
      if (state.role == "مشترى") {
        navigation.goToAddBuyer(context);
      } else if (state.role == "مورد") {
        navigation.goToAddResource(context);
      } else if (state.role == "مستخدم") {
        navigation.goToUserScreen(context);
      } else if (state.role == "ناقل") {
        navigation.goToAddCarrierScreens(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("من فضلك اختر نوع المستخدم أولاً")),
        );
      }
    }
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: SizedBox(
        width: 300,
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00AF6A),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
          ),
          onPressed: state.role == null ? null : handleNavigation,
          child: const Text(
            "متابعة",
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontWeight: FontWeight.w700,
              fontSize: 19,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
