import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class BorrowerAuthService {
  static const baseUrl = 'http://127.0.0.1:8000/api'; //later on phone: PC local network IP
  Future<Map<String, dynamic>> login(
    String phone, String password) async {
    late http.Response response;
    try {
        response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {           
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Accept-Language': 'en',
        },
        body: jsonEncode({
          'phone': phone,
          'password': password,
        }),
      );
    } catch (_) {
      throw Exception('Cannot connect to the server.');
      }

    final Map<String, dynamic> body;

    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map) 
        throw const FormatException();
      body = Map<String, dynamic>.from(decoded);
    } catch (_) {
      throw Exception('Server returned an invalid response');
    }

    if (response.statusCode != 200) {
      final errors = body['errors'];
      if (errors is Map) {
        for (final value in errors.values) {
          if (value is List && value.isNotEmpty) 
            throw Exception(value.first.toString());
        }
      }
      throw Exception(body['message']?.toString() ?? 'Login failed');
    }

    final user = Map<String, dynamic>.from(body['user']);
    if (user['role'] != 'borrower') {
      throw Exception('not a borrower account');
    }

    final token = body['token'] as String;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    await prefs.setString('user_name', user['name'] as String);

    return user;
  }
    Future<String?> getSavedUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_name');
  }
    Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    try {
      if (token != null) {
        await http.post(
          Uri.parse('$baseUrl/logout'),
            headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );
      }
    } finally {
      await prefs.remove('token');
      await prefs.remove('user_name');
    }
  }
}