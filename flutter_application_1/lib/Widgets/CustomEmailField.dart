import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EmailFieldWithButton extends ConsumerStatefulWidget {
  final TextEditingController controller;

  const EmailFieldWithButton({
    super.key,
    required this.controller,
  });

  @override
  ConsumerState<EmailFieldWithButton> createState() =>
      _EmailFieldWithButtonState();
}

class _EmailFieldWithButtonState extends ConsumerState<EmailFieldWithButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: TextField(
        controller: widget.controller,
        textAlign: TextAlign.left,
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(
          hintText: 'example@.com',
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 18),
        ),
      ),
    );
  }
}
