import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'features/authentication/data/auth_repository.dart';
import 'features/authentication/presentation/login_screen.dart';
import 'features/dashboard/presentation/dashboard_screen.dart';
import 'features/appointments/presentation/booking_screen.dart';
import 'features/doctor_dashboard/presentation/doctor_dashboard_screen.dart';
// import 'features/queue_management/presentation/live_queue_screen.dart'; // Handled via specific route param or object passing if needed

class UpchaarApp extends ConsumerWidget {
  const UpchaarApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = GoRouter(
      initialLocation: '/login',
      redirect: (context, state) {
        final user = ref.read(authRepositoryProvider).currentUser;
        final isLoggedIn = user != null;
        final isLoggingIn = state.uri.toString() == '/login';

        if (!isLoggedIn && !isLoggingIn) return '/login';
        if (isLoggedIn && isLoggingIn) return '/dashboard';
        
        // Simple mock check for doctor (In real app, check claims or firestore user doc)
        if (isLoggedIn && user.email == 'doctor@upchaar.com') return '/doctor_dashboard';

        return null; 
      },
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/doctor_dashboard',
          builder: (context, state) => const DoctorDashboardScreen(),
        ),
        GoRoute(
          path: '/booking/:hospitalId',
          builder: (context, state) {
             final hospitalId = state.pathParameters['hospitalId'] ?? 'hospital_1';
             return BookingScreen(hospitalId: hospitalId);
          },
        ),
      ],
      // Add refresh listeneable for auth state changes
      refreshListenable: GoRouterRefreshStream(ref.read(authRepositoryProvider).authStateChanges),
    );

    return MaterialApp.router(
      title: 'Upchaar',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        fontFamily: 'Roboto', 
      ),
      routerConfig: router,
    );
  }
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final dynamic _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

