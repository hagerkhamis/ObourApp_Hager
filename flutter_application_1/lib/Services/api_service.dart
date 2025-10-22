import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://jamlole.digitalelite.com.sa/api/v1';

  Future<Map<String, dynamic>> login(String phone, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'phone': phone, 'password': password}),
    );
    print("🔹 Login Request: phone=$phone");
    print("🔹 Status code: ${response.statusCode}");
    print("🔹 Response body: ${response.body}");
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> signup(String phone, String password, String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'phone': phone, 'password': password, 'email': email}),
    );
    print("🔹 Signup Request: phone=$phone, email=$email");
    print("🔹 Status code: ${response.statusCode}");
    print("🔹 Response body: ${response.body}");
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> getRoles() async {
    final response = await http.get(Uri.parse('$baseUrl/roles'));
    print("🔹 Get Roles Status code: ${response.statusCode}");
    print("🔹 Response body: ${response.body}");
    final data = jsonDecode(response.body);
    return data['data'];
  }

  Future<Map<String, dynamic>> getUserInfo(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/auth/me'),
      headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'},
    );
    print("🔹 Get User Info Status code: ${response.statusCode}");
    print("🔹 Response body: ${response.body}");
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> sendCodeTest(String email) async {
    final response = await http.get(Uri.parse('$baseUrl/users'));
    print("🔹 SendCodeTest Request: email=$email");
    print("🔹 Status code: ${response.statusCode}");
    print("🔹 Response body: ${response.body}");

    return {'status': 'success', 'message': 'تم إرسال الكود بنجاح (تجريبي)'};
  }
}
