import 'package:go_router/go_router.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';

/// Single-screen router configuration for Notice 101.
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'notices',
      builder: (context, state) => const NoticesScreen(),
    ),
  ],
);
