import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app_router.dart';
import '../cubit/exercises_cubit.dart';
import '../cubit/exercises_state.dart';
import '../widgets/exercise_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final favorites = state.favorites;
        if (favorites.isEmpty) {
          return Scaffold(
            appBar: AppBar(
              leading: BackButton(onPressed: () => context.pop()),
              title: const Text('Избранные упражнения'),
            ),
            body: const _EmptyFavorites(),
          );
        }

        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: const Text('Избранные упражнения'),
          ),
          body: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final exercise = favorites[index];
              return Dismissible(
                key: ValueKey('favorite_${exercise.id}'),
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                secondaryBackground: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) => context.read<ExercisesCubit>().removeExercise(exercise.id),
                child: ExerciseCard(
                  item: exercise,
                  onTap: () => context.pushNamed(
                    ExercisesRoute.detail.name,
                    pathParameters: {'id': exercise.id},
                  ),
                  onToggleFavorite: () => context.read<ExercisesCubit>().toggleFavorite(exercise.id),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  const _EmptyFavorites();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text('Список избранных упражнений пуст. Добавьте упражнения, которые хотите видеть под рукой.'),
      ),
    );
  }
}
