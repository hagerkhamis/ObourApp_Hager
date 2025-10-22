import 'package:flutter/material.dart';

class CustomTextFieldSimple extends StatelessWidget {
  final String label;
  final String hintText;
  final String value;
  final TextInputType keyboardType;
  final Function(String) onChanged;
  final Widget? suffixIcon;

  const CustomTextFieldSimple({
    super.key,
    required this.label,
    required this.hintText,
    required this.value,
    this.keyboardType = TextInputType.text,
    required this.onChanged,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: value);

    return Directionality(
      textDirection: TextDirection.rtl, // الاتجاه من اليمين لليسار
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end, // كل حاجة تبدأ من اليمين
        children: [
          Align(
            alignment: Alignment.centerRight, // الكلمة فوق بالضبط يمين
            child: Text(
              label,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Tajawal',
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            onChanged: onChanged,
            obscureText: label.contains('المرور'),
            textAlign: TextAlign.right, // النص داخل الحقل يبدأ من اليمين
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(
                color: Colors.grey,
                fontFamily: 'Tajawal',
              ),
              hintTextDirection: TextDirection.rtl,
              alignLabelWithHint: true,
              filled: true,
              fillColor: Colors.grey.shade100,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide(color: Colors.grey.shade400),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide(color: Colors.grey.shade400),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: const BorderSide(color: Colors.green, width: 1.5),
              ),
              prefixIcon: suffixIcon, // تبقى على الشمال بدون تغيير
            ),
          ),
        ],
      ),
    );
  }
}
