
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final borrowerRoutes = [
  GoRoute(
    path: '/borrower/login',
    builder: (context, state) => const Scaffold(
      body: Center(
        child: Text('Borrower Login (placeholder)'),
      ),
    ),
  ),
];
