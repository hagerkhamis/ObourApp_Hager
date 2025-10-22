import 'dart:io';

class LoginState {
  final String phone;
  final String password;
  final String email;
  final String status;
  final String role;
  final String region;
  final String institutionName;
  final String idNumber;
  final String resourceType;
  final String resourceName;
  final String address;
  final File? image;
  final String selectedUser;

  const LoginState({
    this.phone = '',
    this.password = '',
    this.email = '',
    this.status = 'نشط',
    this.role = 'جماعى',
    this.region = '',
    this.institutionName = '',
    this.idNumber = '',
    this.resourceType = '',
    this.resourceName = '',
    this.address = '',
    this.image,
        this.selectedUser = '', 
  });

  LoginState copyWith({
    String? phone,
    String? password,
    String? email,
    String? status,
    String? role,
    String? region,
    String? institutionName,
    String? idNumber,
    String? resourceType,
    String? resourceName,
    String? address,
    File? image,
    String? selectedUser,
  }) {
    return LoginState(
      phone: phone ?? this.phone,
      password: password ?? this.password,
      email: email ?? this.email,
      status: status ?? this.status,
      role: role ?? this.role,
      region: region ?? this.region,
      institutionName: institutionName ?? this.institutionName,
      idNumber: idNumber ?? this.idNumber,
      resourceType: resourceType ?? this.resourceType,
      resourceName: resourceName ?? this.resourceName,
      address: address ?? this.address,
      image: image ?? this.image,
      selectedUser: selectedUser ?? this.selectedUser,
    );
  }
}