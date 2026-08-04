import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:jobfolio/features/auth/screens/login_screen.dart';
import 'package:jobfolio/features/auth/screens/signup_screen.dart';
import 'package:jobfolio/features/dashboard/screens/dashboard_screen.dart';
import 'package:jobfolio/features/documents/screens/documents_screen.dart';
import 'package:jobfolio/features/jobs/screens/add_job_screen.dart';
import 'package:jobfolio/features/jobs/screens/job_detail_screen.dart';
import 'package:jobfolio/features/jobs/screens/job_list_screen.dart';
import 'package:jobfolio/features/jobs/screens/kanban_screen.dart';
import 'package:jobfolio/features/settings/screens/settings_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// App-wide route configuration using GoRouter.
///
/// GoRouter provides declarative routing with deep link support, which is
/// important for mobile apps. The `redirect` callback ensures unauthenticated
/// users are sent to the login screen.
///
/// Route structure:
///   /login        — LoginScreen
///   /signup       — SignupScreen
///   /             — DashboardScreen (home, requires auth)
///   /jobs         — KanbanScreen
///   /jobs/list    — JobListScreen
///   /jobs/add     — AddJobScreen
///   /jobs/:id     — JobDetailScreen
///   /documents    — DocumentsScreen
///   /settings     — SettingsScreen
final GoRouter appRouter = GoRouter(
  // Start on the dashboard (home) when authenticated
  initialLocation: '/',

  // Redirect unauthenticated users to login
  redirect: (BuildContext context, GoRouterState state) {
    // Check if the user is currently signed in via Supabase
    final isLoggedIn = Supabase.instance.client.auth.currentSession != null;

    // These routes are accessible without authentication
    final isAuthRoute =
        state.matchedLocation == '/login' ||
        state.matchedLocation == '/signup';

    // Not logged in and not on an auth page → redirect to login
    if (!isLoggedIn && !isAuthRoute) {
      return '/login';
    }

    // Logged in but on an auth page → redirect to home
    if (isLoggedIn && isAuthRoute) {
      return '/';
    }

    // No redirect needed
    return null;
  },

  routes: [
    // -- Auth routes (no auth required) --
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),

    // -- Protected routes (auth required via redirect above) --
    GoRoute(
      path: '/',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/jobs',
      builder: (context, state) => const KanbanScreen(),
    ),
    GoRoute(
      path: '/jobs/list',
      builder: (context, state) => const JobListScreen(),
    ),
    GoRoute(
      path: '/jobs/add',
      builder: (context, state) => const AddJobScreen(),
    ),
    GoRoute(
      path: '/jobs/:id',
      builder: (context, state) {
        // Extract the job ID from the URL path parameter
        final jobId = state.pathParameters['id']!;
        return JobDetailScreen(jobId: jobId);
      },
    ),
    GoRoute(
      path: '/documents',
      builder: (context, state) => const DocumentsScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
