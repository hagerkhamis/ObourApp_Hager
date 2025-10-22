import 'package:flutter/material.dart';
import 'package:flutter_application_1/Pages/add_buyer_screen.dart';
import 'package:flutter_application_1/Pages/add_carreir_screen.dart';
import 'package:flutter_application_1/Pages/add_resource_screen.dart';
import 'package:flutter_application_1/Pages/forget_password_screen.dart';
import 'package:flutter_application_1/Pages/login_screen.dart';
import 'package:flutter_application_1/Pages/page3.dart';
import 'package:flutter_application_1/Pages/register_screen.dart';
import 'package:flutter_application_1/Pages/send_code_screen.dart';
import 'package:flutter_application_1/Pages/user_screen.dart';
import 'package:flutter_application_1/Pages/wait_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final navigationProvider = Provider<NavigationController>((ref) {
  return NavigationController(ref);
});
class NavigationController {
  final Ref ref;
  NavigationController(this.ref);

  void goToPage3(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const Page3()));
  }

  void goToLoginScreen(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  void goToSendCode(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const SendCodePage()));
  }

  void goToWaitPage(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const WaitScreen()));
  }

  void goToUserScreen(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const  UserScreen()));
  }

  void goToRegister(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterPage()));
  }


  void goToAddBuyer(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تسجيل الدخول بنجاح ')),
    );
    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddBuyerScreen()));
  }

  void goToAddResource(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تسجيل الدخول بنجاح ')),
    );
    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddResourceScreen()));
  }

  void goToHomePage(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage()));
  }
    void goToForgetPasswordPage (BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgetPasswordPage()));
  }
    void goToAddCarrierScreens (BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const  AddCarrierScreens()));
  }
  
}
