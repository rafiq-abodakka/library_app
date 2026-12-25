import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../auth/borrower_auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final auth = BorrowerAuthService();
  String? userName;
  bool loading = true;
  bool loggingOut = false;

    @override
  void initState() {
    super.initState();
    _loadName();
  }

  Future<void> _loadName() async {
    final name = await auth.getSavedUserName();
    if (!mounted) return;
    setState(() {
      userName = name;
      loading = false;
    });
  }

  Future<void> _logout() async {
    setState(() => loggingOut = true);
    try {
      await auth.logout();
    } catch (_) {}
    if (!mounted) return;
    context.go('/borrower/login');
  }

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: Center(
        child: loading ?
              const CircularProgressIndicator() : _profileContent(),
      ),
    );
  }

  Widget _profileContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(userName ?? 'No name'),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: loggingOut ? null : _logout,
          child: loggingOut ?
             const CircularProgressIndicator() : const Text('Logout'),
        ),
      ],
    );
  }
}