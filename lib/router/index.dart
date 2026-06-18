import 'dart:convert';

import 'package:go_router/go_router.dart';

import '/pages/home.dart';
import '/pages/login.dart';
import '/pages/embed.dart';
import '/pages/other.dart';
import '/pages/details.dart';
import '/pages/loading.dart';

final GoRouter router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        final Map<String, dynamic> targetData =
            (state.extra as Map<String, dynamic>?) ?? {};
        return Home();
      },
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) {
        final bool targetData = (state.extra as bool?) ?? false;
        return Login(showDialogError: targetData);
      },
    ),
    GoRoute(
      path: '/embed',
      builder: (context, state) {
        final String targetPlatform = (state.extra as String?) ?? "";
        return Embed(platform: targetPlatform);
      },
    ),
    GoRoute(path: '/other', builder: (context, state) => const Other()),
    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final String targetPlatform = (state.extra as String?) ?? "";
        return Details(platform: targetPlatform);
      },
    ),
    GoRoute(
      path: '/loading',
      builder: (context, state) {
        final extra = state.extra;
        final data = extra is Map<String, dynamic> ? extra : {};

        final targetUsername = data['username'] as String;
        final targetOtp = data['otp'] as String;
        final targetLogout = data['islogout'] as bool;

        return Loading(
          username: targetUsername,
          otp: targetOtp,
          islogout: targetLogout,
        );
      },
    ),
  ],
);
