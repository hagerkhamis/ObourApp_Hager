import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Controllers/login_state.dart';
import 'package:flutter_application_1/Services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';


final loginProvider = StateNotifierProvider<LoginController, LoginState>((ref) {
  return LoginController(ref);
});

class LoginController extends StateNotifier<LoginState> {
  final Ref ref;
  final ApiService _api = ApiService();

  LoginController(this.ref) : super(const LoginState());
  void updatePhone(String value) => state = state.copyWith(phone: value);
  void updatePassword(String value) => state = state.copyWith(password: value);
  void updateEmail(String value) => state = state.copyWith(email: value);
  void updateStatus(String value) => state = state.copyWith(status: value);
  void updateRole(String value) => state = state.copyWith(role: value);
  void updateRegion(String value) => state = state.copyWith(region: value);
  void updateInstitutionName(String value) => state = state.copyWith(institutionName: value);
  void updateIdNumber(String value) => state = state.copyWith(idNumber: value);
  void updateResourceType(String value) => state = state.copyWith(resourceType: value);
  void updateResourceName(String value) => state = state.copyWith(resourceName: value);
  void updateAddress(String value) => state = state.copyWith(address: value);
  void updateSelectedUser(String val) {state = state.copyWith(selectedUser: val);

}

  bool _isPicking = false;
  Future<void> pickImage(BuildContext context) async {
    if (_isPicking) return;
    _isPicking = true;
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        state = state.copyWith(image: File(pickedFile.path));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(' تم اختيار الصورة بنجاح')),
        );
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    } finally {
      _isPicking = false;
    }
  }
  Future<void> login(BuildContext context) async {
    try {
      final response = await _api.login(state.phone, state.password);

      if (response['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(' تسجيل الدخول ناجح')),
        );
    
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(' فشل تسجيل الدخول: ${response['message']}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(' خطأ في الاتصال بالسيرفر: $e')),
      );
    }
  }

  Future<void> register(BuildContext context) async {
    try {
      final response = await _api.signup(state.phone, state.password, state.email);

      if (response['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(' تم إنشاء الحساب بنجاح')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(' فشل التسجيل: ${response['message']}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(' خطأ أثناء إنشاء الحساب: $e')),
      );
    }
  }
}
