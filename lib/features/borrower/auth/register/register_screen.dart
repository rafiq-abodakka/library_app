import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../borrower_auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  bool loading = false;
  String? error;
  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }
  Future<void> register() async {
    if (formKey.currentState?.validate() != true) return;
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final response = await http.post(
        Uri.parse('${BorrowerAuthService.baseUrl}/register'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Accept-Language': 'en',
        },
        body: jsonEncode({
          'name': nameController.text.trim(),
          'phone': phoneController.text.trim(),
          'password': passwordController.text,
          'password_confirmation': confirmController.text,  
        }),
      );
      final decoded = jsonDecode(response.body);
      if (decoded is! Map) {
        throw Exception('Invalid server response');
      }
      final body = Map<String, dynamic>.from(decoded);
      if (response.statusCode != 201) {
        final errors = body['errors'];
        if (errors is Map) {
          for (final value in errors.values) {
            if (value is List && value.isNotEmpty) {
              throw Exception(value.first.toString());
            }
          }
        }
        throw Exception(body['message']?.toString() ?? 'Registration failed',);
      }
      final userData = body['user'];
      final token = body['token'];
      if (userData is! Map || token is! String) {
        throw Exception('Invalid server response.');
      }
      final user = Map<String, dynamic>.from(userData);
      if (user['role'] != 'borrower') {
        throw Exception('Registration failed, this is not a borrower account');
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      await prefs.setString('user_name', user['name'].toString());
      if (!mounted) return;
      context.go('/borrower/home');
    } catch(e) {
       if (!mounted) return;
       setState(() {
         error = e.toString(); });
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Full name'),
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? 'Enter your name' : null,    
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone number'),
                validator: (value) =>
                    value == null || !RegExp(r'^\+?\d{9,15}$').hasMatch(value.trim()) ?
                        'Enter a valid phone number' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
                validator: (value) =>  (value == null || value.isEmpty) ?
                                        'Enter a password' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: confirmController,
                obscureText: true,
                decoration: const InputDecoration( labelText: 'Confirm password',),
                validator: (value) => value != passwordController.text ?
                                       'Passwords do not match' : null,  
              ),
              if (error != null)
                Text(error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loading ? null : register,
                      child: loading ? 
                       const CircularProgressIndicator() : const Text('Register'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

