import 'package:flutter/material.dart';
import 'package:flutter_application_1/Widgets/RoleSelector.dart';
import 'package:flutter_application_1/Widgets/WaitHeader.dart';
import 'package:flutter_application_1/Widgets/waitcontinuebutton.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WaitScreen extends ConsumerWidget {
  const WaitScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          WaitHeader(screenHeight: screenHeight, screenWidth: screenWidth),
          const SizedBox(height: 50),
          const RoleSelector(),
          const SizedBox(height: 50),
          const WaitContinueButton(),
        ],
      ),
    );
  }
}
























