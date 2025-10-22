import 'package:flutter/material.dart';
import 'package:flutter_application_1/Controllers/login_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RoleSelector extends ConsumerWidget {
  const RoleSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginProvider);
    final controller = ref.read(loginProvider.notifier);

    final Map<String, String> roleImages = {
      "مورد": "assets/recource.png",
      "مستخدم": "assets/user1.png",
      "مشترى": "assets/buy.png",
      "ناقل": "assets/carrier.png",
    };

    Widget buildRole(String role) {
      final isSelected = state.role == role;
      return GestureDetector(
        onTap: () => controller.updateRole(role),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 124,
          height: 130,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF00AF6A) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFF00AF6A),
              width: 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                roleImages[role] ?? '',
                width: 50,
                height: 50,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.image_not_supported,
                    size: 50,
                    color: Colors.grey,
                  );
                },
              ),
              const SizedBox(height: 10),
              // النص
              Text(
                role,
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: isSelected ? Colors.white : const Color(0xFF00AF6A),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildRole("مورد"),
            const SizedBox(width: 60),
            buildRole("مستخدم"),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildRole("مشترى"),
            const SizedBox(width: 60),
            buildRole("ناقل"),
          ],
        ),
      ],
    );
  }
}
