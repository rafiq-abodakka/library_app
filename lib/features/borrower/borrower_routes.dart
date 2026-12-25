import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'auth/login/login_screen.dart';
import 'home/borrower_home_screen.dart';
import 'books/book_details_screen.dart';
import 'auth/register/register_screen.dart';

final borrowerRoutes = [
  GoRoute(
    path: '/borrower/login',
    builder: (context, state) => const LoginScreen(),
  ),
  GoRoute(
    path: '/borrower/register',
    builder: (context, state) => const RegisterScreen(),
  ),
  GoRoute(
    path: '/borrower/home',
    builder: (context, state) => const BorrowerHomeScreen(),
  ),
  GoRoute(
    path: '/borrower/books/:bookId',
    builder: (context, state) {
      final id = int.tryParse(state.pathParameters['bookId'] ?? '');
      if (id == null) {
        return const Scaffold(body: Center(child: Text('Invalid book ID')));
      }
      return BookDetailsScreen(bookId: id);
    },
  ),
];
