import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  const AppRouter._();

  GoRouter initRouter() {
    return GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const SizedBox.shrink(),
        ),
        GoRoute(
          path: '/paywall',
          builder: (context, state) => const SizedBox.shrink(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const SizedBox.shrink(),
        ),
      ],
    );
  }
}
