import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:luzhniki_mobile/screens/home_screen.dart';
import 'package:luzhniki_mobile/screens/login_screen.dart';
import 'package:luzhniki_mobile/screens/profile_screen.dart';
import 'package:luzhniki_mobile/screens/courts_screen.dart';
import 'package:luzhniki_mobile/screens/trainings_screen.dart';
import 'package:luzhniki_mobile/screens/memberships_screen.dart';
import 'package:luzhniki_mobile/screens/support_screen.dart';
import 'package:luzhniki_mobile/screens/my_bookings_screen.dart';
import 'package:luzhniki_mobile/theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: LuzhnikiApp()));
}

class LuzhnikiApp extends StatelessWidget {
  const LuzhnikiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Лужники - Теннис',
      theme: AppTheme.lightTheme,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}

final _router = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/courts',
      builder: (context, state) {
        final type = state.uri.queryParameters['type'];
        return CourtsScreen(type: type);
      },
    ),
    GoRoute(
      path: '/trainings',
      builder: (context, state) => const TrainingsScreen(),
    ),
    GoRoute(
      path: '/memberships',
      builder: (context, state) => const MembershipsScreen(),
    ),
    GoRoute(
      path: '/support',
      builder: (context, state) => const SupportScreen(),
    ),
    GoRoute(
      path: '/bookings',
      builder: (context, state) => const MyBookingsScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);
