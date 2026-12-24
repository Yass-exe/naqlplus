import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/register_screen.dart';
import '../features/auth/welcome_screen.dart';
import '../features/bookings/booking_screen.dart';
import '../features/bookings/travel_screen.dart';
import '../features/destinations/destinations_screen.dart';
import '../features/favorites/favorites_screen.dart';
import '../features/history/history_screen.dart';
import '../features/home/home_screen.dart';
import '../features/profile/profile_page.dart';
import '../features/search/results_screen.dart';
import '../features/search/search_screen.dart';
import '../features/trips/trip_details_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  // Logging in or out makes the router check where the user may be.
  final sessionChanged = ValueNotifier(0);
  ref.listen(sessionProvider, (_, _) => sessionChanged.value++);

  final router = GoRouter(
    refreshListenable: sessionChanged,
    redirect: (context, state) {
      final isLoggedIn = ref.read(sessionProvider) != null;
      final path = state.uri.path;
      final isAtDoor = path == '/login' || path == '/register';
      if (!isLoggedIn) return isAtDoor ? null : '/login';
      return isAtDoor ? '/welcome' : null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, _) => const RegisterScreen()),
      GoRoute(path: '/welcome', builder: (_, _) => const WelcomeScreen()),
      GoRoute(
        path: '/',
        builder: (_, _) => const HomeScreen(),
        routes: [
          GoRoute(
            path: 'search',
            builder: (_, _) => const SearchScreen(),
            routes: [
              GoRoute(
                path: 'results',
                builder: (_, _) => const ResultsScreen(),
              ),
            ],
          ),
          GoRoute(path: 'profile', builder: (_, _) => const ProfilePage()),
          GoRoute(path: 'history', builder: (_, _) => const HistoryScreen()),
          GoRoute(
            path: 'favorites',
            builder: (_, _) => const FavoritesScreen(),
          ),
          GoRoute(
            path: 'destinations',
            builder: (_, _) => const DestinationsScreen(),
          ),
          GoRoute(
            path: 'trips/:id',
            builder: (_, state) =>
                TripDetailsScreen(tripId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: 'bookings/:code',
            builder: (_, state) => BookingScreen(
              code: state.pathParameters['code']!,
              isNew: state.uri.queryParameters['new'] == '1',
            ),
            routes: [
              GoRoute(
                path: 'travel',
                builder: (_, state) =>
                    TravelScreen(code: state.pathParameters['code']!),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  ref.onDispose(sessionChanged.dispose);
  return router;
});
