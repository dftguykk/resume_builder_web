import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/profile/views/home_view.dart';
import '../features/profile/views/resume_view.dart';
import '../features/github/views/github_stats_view.dart';

final _navKey = GlobalKey<NavigatorState>();

class AppRouter {
  static GoRouter create() => GoRouter(
        navigatorKey: _navKey,
        initialLocation: '/',
        routes: [
          GoRoute(
            path: '/',
            builder: (_, __) => const HomeView(),
            routes: [
              GoRoute(
                path: 'resume/:id',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  final openEdit = state.extra == true;
                  return ResumeView(id: id, openEditOnStart: openEdit);
                },
              ),
              GoRoute(
                path: 'github/:username',
                builder: (context, state) {
                  final username = state.pathParameters['username']!;
                  return GithubStatsView(username: username);
                },
              ),
            ],
          ),
        ],
      );
}

