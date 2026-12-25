import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../borrower_auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final auth = BorrowerAuthService();

  bool loading = false;
  bool hidePassword = true;
  String? error;

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (formKey.currentState?.validate() != true) 
      return;
    setState(()
    {
      loading = true;
      error = null;
    }
    );
  try {
    await auth.login(
      phoneController.text.trim(),
      passwordController.text,
    );
    if (mounted)
      context.go('/borrower/home');
  }catch (e) {
      if (mounted)
        setState(() => error = e.toString());
  }finally {
      if (mounted) 
       setState(() => loading = false);
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Borrower Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const Text('Welcome to the library'),
                const SizedBox(height: 8),
                const Text('Sign in to borrow books'),
                const SizedBox(height: 24),
                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone number',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || !RegExp(r'^\+?\d{9,15}$').hasMatch(value.trim())){
                      return 'Enter a valid phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(hidePassword? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => hidePassword = !hidePassword),       
                    ),
                  ),
                validator: (value) => ( value == null || value.isEmpty ) ?
                                        'Enter your password' : null,
                ),
                const SizedBox(height: 16),
                if (error != null)
                  Text(error!, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: loading ? null : login,
                    child: loading ? 
                      const CircularProgressIndicator() : const Text('Login'),
                  ),
                ),
                TextButton(
                   onPressed: () => context.push('/borrower/register'),
                   child: const Text('Create an account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}