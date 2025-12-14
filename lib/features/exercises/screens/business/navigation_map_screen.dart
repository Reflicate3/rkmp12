import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app_router.dart';
import '../../cubit/exercises_cubit.dart';
import '../../cubit/exercises_state.dart';

class NavigationMapScreen extends StatelessWidget {
  const NavigationMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final total = state.allExercises.length;
        final favorites = state.favorites.length;
        final routesCount = AppRouter.routeGraph.fold<int>(0, (prev, node) => prev + node.children.length + 1);
        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: const Text('Карта навигации'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  title: Text('Всего маршрутов: $routesCount'),
                  subtitle: Text('Упражнений: $total / Избранное: $favorites'),
                ),
              ),
              const SizedBox(height: 16),
              ...AppRouter.routeGraph.map((node) => _RouteCard(node: node)),
            ],
          ),
        );
      },
    );
  }
}

class _RouteCard extends StatelessWidget {
  final RouteNode node;

  const _RouteCard({required this.node});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final title = _routeTitle(node.route);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.route),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: Theme.of(context).textTheme.titleMedium),
                      Text(node.route.path, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                Text(node.route.name),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: node.children
                  .map(
                    (child) => ActionChip(
                      avatar: const Icon(Icons.open_in_new, size: 16),
                      label: Text(_routeTitle(child)),
                      onPressed: () => _handleTap(context, child),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _handleTap(BuildContext context, ExercisesRoute route) {
    if (route == ExercisesRoute.detail) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Открыть карточку без id нельзя — выберите упражнение из списка.')),
      );
      return;
    }
    context.pushNamed(route.name);
  }
}

String _routeTitle(ExercisesRoute route) {
  switch (route) {
    case ExercisesRoute.home:
      return 'Главный экран';
    case ExercisesRoute.about:
      return 'О приложении';
    case ExercisesRoute.gallery:
      return 'Галерея';
    case ExercisesRoute.favorites:
      return 'Избранное';
    case ExercisesRoute.add:
      return 'Добавить упражнение';
    case ExercisesRoute.detail:
      return 'Карточка упражнения';
    case ExercisesRoute.routeMap:
      return 'Карта навигации';
    case ExercisesRoute.programs:
      return 'Программы';
    case ExercisesRoute.planner:
      return 'Планировщик';
    case ExercisesRoute.analytics:
      return 'Аналитика';
    case ExercisesRoute.progress:
      return 'Прогресс';
  }
}
