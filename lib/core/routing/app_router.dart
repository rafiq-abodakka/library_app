import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/borrower/borrower_routes.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/admin/dashboard/dashboard_screen.dart';
import '../../features/admin/books/books_screen.dart';
import '../../features/admin/books/add_book_screen.dart';
import '../../features/admin/books/edit_book_screen.dart';
import '../../features/admin/orders/orders_screen.dart';
import '../../features/admin/payments/payments_screen.dart';
import '../../features/admin/reports/reports_screen.dart';
import '../../features/admin/notifications/notifications_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) => '/borrower/login',
    ),
    GoRoute(
      path: '/admin/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/admin',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/admin/books',
      builder: (context, state) => const BooksScreen(),
    ),
    GoRoute(
      path: '/admin/books/add',
      builder: (context, state) => const AddBookScreen(),
    ),
    GoRoute(
      path: '/admin/books/edit/:index',
      builder: (context, state) {
        final index = int.parse(state.pathParameters['index']!);
        return EditBookScreen(index: index);
      },
    ),
    GoRoute(
      path: '/admin/orders',
      builder: (context, state) => const OrdersScreen(),
    ),
    GoRoute(
      path: '/admin/payments',
      builder: (context, state) => const PaymentsScreen(),
    ),
    GoRoute(
      path: '/admin/reports',
      builder: (context, state) => const ReportsScreen(),
    ),
    GoRoute(
      path: '/admin/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    ...borrowerRoutes,
  ],
);
