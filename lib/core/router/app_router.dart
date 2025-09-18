import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:interview_caxita/core/router/route_names.dart';
import 'package:interview_caxita/features/onBoarding/presentation/pages/on_boarding_screen.dart';
import 'package:interview_caxita/features/result/presentation/pages/home_screen.dart';

final GlobalKey<NavigatorState> routeNavigationKey =
    GlobalKey<NavigatorState>();
final approuter = GoRouter(
  navigatorKey: routeNavigationKey,
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      name: RouteNames.onBoarding,
      pageBuilder: (context, state) =>
          MaterialPage(child: const OnBoardingScreen(), key: state.pageKey),
      routes: [
        GoRoute(
          path: 'home',
          name: RouteNames.home,
          pageBuilder: (context, state) =>
              MaterialPage(child: const HomeScreen(), key: state.pageKey),
        ),
      ],
    ),
  ],
);
