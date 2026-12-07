import 'dart:async';

import 'package:car_rent_client/src/app_shell.dart';
import 'package:car_rent_client/src/features/authentication/data/auth_repository.dart';
import 'package:car_rent_client/src/features/authentication/presentation/login_screen.dart';
import 'package:car_rent_client/src/features/authentication/presentation/sign_up_screen.dart';
import 'package:car_rent_client/src/features/car/presentation/car_details/car_detail_screen.dart';
import 'package:car_rent_client/src/features/splash/splash_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

enum AppRoute { splash, login, signUp, home, carDetail }

bool splashShown = false;

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> subscription;

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }
}

final goRouterProvider = Provider<GoRouter>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final refresh = GoRouterRefreshStream(authRepository.authStateChanges());
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    refreshListenable: refresh,
    redirect: (context, state) {
      final location = state.matchedLocation;
      if (!splashShown) return location == '/splash' ? null : '/splash';

      final isLoggedIn = authRepository.currentUser != null;
      final isAuthPage = location == '/login' || location == '/signup';

      if (!isLoggedIn && !isAuthPage) return '/login';
      if (isLoggedIn && (isAuthPage || location == '/splash')) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        name: AppRoute.splash.name,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        name: AppRoute.login.name,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: AppRoute.signUp.name,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/',
        name: AppRoute.home.name,
        builder: (context, state) => const AppShell(),
        routes: [
          GoRoute(
            path: 'car/:id',
            name: AppRoute.carDetail.name,
            builder: (context, state) {
              final carId = state.pathParameters['id']!;
              return CarDetailScreen(carId: carId);
            },
          ),
        ],
      ),
    ],
  );
});
