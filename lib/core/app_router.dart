import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../pages/auth/signin_biometric_page.dart';
import '../pages/auth/signin_new_page.dart';
import '../pages/auth/signin_page.dart';
import '../pages/auth/signin_password_page.dart';
import '../pages/auth/signin_pin_page.dart';
import '../pages/auth/signup_page.dart';
import '../pages/main/analysis_page.dart';
import '../pages/main/detail_page.dart';
import '../pages/main/education_page.dart';
import '../models/analysis_models.dart';
import '../pages/main/history_detail_page.dart';
import '../pages/main/history_page.dart';
import '../pages/main/home_page.dart';
import '../pages/main/profile_page.dart';
import '../pages/main/shell_page.dart';
import '../pages/splash_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, __) => const SplashPage()),
    GoRoute(path: '/signin-new', builder: (_, __) => const SignInNewPage()),
    GoRoute(
      path: '/signin',
      builder: (_, __) => const SignInPage(),
      routes: [
        GoRoute(
          path: 'password',
          builder: (_, __) => const SignInPasswordPage(),
        ),
        GoRoute(
          path: 'pin',
          builder: (_, __) => const SignInPinPage(),
        ),
        GoRoute(
          path: 'biometric',
          builder: (_, __) => const SignInBiometricPage(),
        ),
      ],
    ),
    GoRoute(path: '/signup', builder: (_, __) => const SignUpPage()),
    ShellRoute(
      builder: (_, __, child) => ShellPage(child: child),
      routes: [
        GoRoute(path: '/home', builder: (_, __) => const HomePage()),
        GoRoute(path: '/analysis', builder: (_, __) => const AnalysisPage()),
        GoRoute(
          path: '/history',
          builder: (_, __) => const HistoryPage(),
          routes: [
            GoRoute(
              path: ':id',
              builder: (_, state) => HistoryDetailPage(
                analysis: state.extra as UserAnalysis,
              ),
            ),
          ],
        ),
        GoRoute(
          path: '/education',
          builder: (_, __) => const EducationPage(),
          routes: [
            GoRoute(
              path: 'diseases/:id',
              builder: (_, state) => DiseaseDetailPage(
                id: int.parse(state.pathParameters['id']!),
              ),
            ),
            GoRoute(
              path: 'symptoms/:id',
              builder: (_, state) => SymptomDetailPage(
                id: int.parse(state.pathParameters['id']!),
              ),
            ),
          ],
        ),
        GoRoute(path: '/profile', builder: (_, __) => const ProfilePage()),
      ],
    ),
  ],
  errorBuilder: (_, state) => Scaffold(
    body: Center(child: Text('Page not found: ${state.error}')),
  ),
);
