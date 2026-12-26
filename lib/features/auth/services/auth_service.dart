import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/services/api_service.dart';

class AuthService {
  static Future<Map<String, dynamic>> login(
    String phone,
    String password,
  ) async {
    final response = await ApiService.post('login', {
      'phone': phone,
      'password': password,
    });

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('token', data['token']);
      await prefs.setString('role', data['user']['role']);

      return data['user'];
    }

    throw Exception(data['message'] ?? 'فشل تسجيل الدخول');
  }

  static Future<void> logout() async {
    await ApiService.post('logout', {});

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('role');
  }
}