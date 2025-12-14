import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'features/exercises/navigation_args.dart';
import 'features/exercises/screens/about_screen.dart';
import 'features/exercises/screens/add_exercise_screen.dart';
import 'features/exercises/screens/business/analytics_screen.dart';
import 'features/exercises/screens/business/navigation_map_screen.dart';
import 'features/exercises/screens/business/planner_screen.dart';
import 'features/exercises/screens/business/programs_screen.dart';
import 'features/exercises/screens/business/progress_screen.dart';
import 'features/exercises/screens/exercise_detail_screen.dart';
import 'features/exercises/screens/exercises_container.dart';
import 'features/exercises/screens/favorites_screen.dart';
import 'features/exercises/screens/gallery_screen.dart';

enum ExercisesRoute {
  home('/'),
  about('about'),
  gallery('gallery'),
  favorites('favorites'),
  add('add'),
  detail('detail/:id'),
  routeMap('route-map'),
  programs('programs'),
  planner('planner'),
  analytics('analytics'),
  progress('progress');

  const ExercisesRoute(this.path);
  final String path;
}

class RouteNode {
  final ExercisesRoute route;
  final List<ExercisesRoute> children;

  const RouteNode(this.route, [this.children = const []]);
}

class AppRouter {
  static const List<RouteNode> routeGraph = [
    RouteNode(
      ExercisesRoute.home,
      [
        ExercisesRoute.add,
        ExercisesRoute.detail,
        ExercisesRoute.favorites,
        ExercisesRoute.about,
        ExercisesRoute.gallery,
        ExercisesRoute.routeMap,
        ExercisesRoute.programs,
        ExercisesRoute.planner,
        ExercisesRoute.analytics,
        ExercisesRoute.progress,
      ],
    ),
  ];

  static final router = GoRouter(
    initialLocation: ExercisesRoute.home.path,
    routes: [
      GoRoute(
        path: ExercisesRoute.home.path,
        name: ExercisesRoute.home.name,
        builder: (context, state) => const ExercisesContainer(),
        routes: [
          GoRoute(
            path: ExercisesRoute.about.path,
            name: ExercisesRoute.about.name,
            builder: (context, state) => const AboutScreen(),
          ),
          GoRoute(
            path: ExercisesRoute.gallery.path,
            name: ExercisesRoute.gallery.name,
            builder: (context, state) {
              final args = state.extra is GalleryArgs ? state.extra as GalleryArgs : const GalleryArgs();
              return GalleryScreen(hideBack: args.hideBack);
            },
          ),
          GoRoute(
            path: ExercisesRoute.favorites.path,
            name: ExercisesRoute.favorites.name,
            builder: (context, state) => const FavoritesScreen(),
          ),
          GoRoute(
            path: ExercisesRoute.add.path,
            name: ExercisesRoute.add.name,
            builder: (context, state) => const AddExerciseScreen(),
          ),
          GoRoute(
            path: ExercisesRoute.detail.path,
            name: ExercisesRoute.detail.name,
            builder: (context, state) {
              final id = state.pathParameters['id'];
              if (id == null) {
                return const _UnknownScreen();
              }
              return ExerciseDetailScreen(exerciseId: id);
            },
          ),
          GoRoute(
            path: ExercisesRoute.routeMap.path,
            name: ExercisesRoute.routeMap.name,
            builder: (context, state) => const NavigationMapScreen(),
          ),
          GoRoute(
            path: ExercisesRoute.programs.path,
            name: ExercisesRoute.programs.name,
            builder: (context, state) => const ProgramsScreen(),
          ),
          GoRoute(
            path: ExercisesRoute.planner.path,
            name: ExercisesRoute.planner.name,
            builder: (context, state) => const PlannerScreen(),
          ),
          GoRoute(
            path: ExercisesRoute.analytics.path,
            name: ExercisesRoute.analytics.name,
            builder: (context, state) => const AnalyticsScreen(),
          ),
          GoRoute(
            path: ExercisesRoute.progress.path,
            name: ExercisesRoute.progress.name,
            builder: (context, state) => const ProgressScreen(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => const _UnknownScreen(),
  );
}

class _UnknownScreen extends StatelessWidget {
  const _UnknownScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Маршрут не найден')),
    );
  }
}
