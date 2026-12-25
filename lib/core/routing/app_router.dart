import 'package:go_router/go_router.dart';

import '../../features/borrower/borrower_routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', redirect: (context, state) => '/borrower/login'),
    ...borrowerRoutes,
  ],
);
