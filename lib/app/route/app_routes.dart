import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../modules/auth/login.dart';
import 'app_bindings.dart';

class AppRoutes {
  // Route names - keep same naming convention
  static const login = '/login';
  static const forgotPassword = '/forgotPassword';
  static const mainDashboard = '/restaurant';


  // Initialize bindings once at app start
  static void initializeBindings() {
    AppBindings().dependencies();
  }

  // Simple Go Router configuration for mobile
  static final GoRouter router = GoRouter(
    initialLocation: login,
    routes: [
      GoRoute(
          path: login,
          builder: (context, state) =>  AsyncStateDemoView()
      ),

      GoRoute(
        path: forgotPassword,
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: mainDashboard,
        builder: (context, state) => const Placeholder(),
      ),

      // GoRoute(
      //   path: selectItem,
      //   builder: (context, state) {
      //     final table = state.extra as Map<String, dynamic>?; // Retrieve extra here
      //     return Placeholder(table: table); // Pass to widget
      //   },
      // ),
    ],
  );
}

// navigation_service.dart - Simple navigation helpers
class NavigationService {
  static final GoRouter _router = AppRoutes.router;

  // Simple navigation methods
  static void goToLogin() {
    _router.go(AppRoutes.login);
  }

  static void goToMainDashboard() {
    _router.push(AppRoutes.mainDashboard);
  }


  static void goBack() {
    if (_router.canPop()) {
      _router.pop();
    }
  }

  static bool canGoBack() => _router.canPop();
}
