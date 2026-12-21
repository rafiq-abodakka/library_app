import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget
{
  const LoginScreen();
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> 
{
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(title: const Text('Borrower Account Login')),
      body: const Padding(
          padding: EdgeInsets.all(24),
          child: Column(
          children: [
            Text('Welcome to the library'),
            SizedBox(height: 12),
            Text('Sign in to borrow books'),
          ],
          ),
     ),
    );
  }
}
