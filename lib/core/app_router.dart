import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/onboarding_screen.dart';
import '../features/home/presentation/main_layout.dart';
import '../features/nutrition/presentation/nutrition_screen.dart';
import '../features/workout/presentation/workout_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import 'utils/placeholders.dart';

// Claves globales para manejar el estado de la navegación
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      // Rutas anidadas con menú inferior (ShellRoute)
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainLayout(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            parentNavigatorKey: _shellNavigatorKey,
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/rutinas',
            parentNavigatorKey: _shellNavigatorKey,
            builder: (context, state) => const WorkoutScreen(),
          ),
          GoRoute(
            path: '/alimentos',
            parentNavigatorKey: _shellNavigatorKey,
            builder: (context, state) => const NutritionScreen(),
          ),
        ],
      ),
    ],
  );
});
