import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginService {
  // Use 10.0.2.2 for Android Emulator, or localhost for iOS/Web, or actual IP
  static const String baseUrl = "http://10.0.2.2:8069";
  static const String databaseName = "odoopsls";

  static final LoginService _instance = LoginService._internal();
  factory LoginService() => _instance;
  LoginService._internal();

  Map<String, dynamic>? currentUser;

  // --- AUTH ---
  Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/psls/login'),
        headers: {
          'Content-Type': 'application/json',
          'X-Odoo-Database': databaseName,
        },
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          currentUser = data['staff'];
          return true;
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
