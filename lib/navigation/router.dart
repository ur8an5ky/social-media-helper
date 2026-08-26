import 'package:go_router/go_router.dart';

import '../screens/home/home_screen.dart';
import '../screens/preview/preview_screen.dart';
import '../screens/squad/squad_screen.dart';
import '../screens/goal/goal_screen.dart';
import '../screens/score/score_screen.dart';
import '../screens/configuration/configuration_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../widgets/bottom_nav_shell.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => BottomNavShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/preview',
          builder: (context, state) => const PreviewScreen(),
        ),
        GoRoute(
          path: '/squad',
          builder: (context, state) => const SquadScreen(),
        ),
        GoRoute(path: '/goal', builder: (context, state) => const GoalScreen()),
        GoRoute(
          path: '/score',
          builder: (context, state) => const ScoreScreen(),
        ),
        GoRoute(
          path: '/configuration',
          builder: (context, state) => const ConfigurationScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);