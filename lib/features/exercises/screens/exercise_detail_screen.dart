import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practice7/core/models/exercise.dart';

import '../cubit/exercises_cubit.dart';
import '../cubit/exercises_state.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final String exerciseId;

  const ExerciseDetailScreen({super.key, required this.exerciseId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final exercise = state.allExercises.firstWhere(
          (item) => item.id == exerciseId,
          orElse: () => Exercise(
            id: 'missing',
            title: 'Упражнение не найдено',
            muscle: MuscleGroup.fullBody,
            equipment: Equipment.bodyweight,
            difficulty: Difficulty.beginner,
            description: 'Попробуйте обновить список или вернуться назад.',
            createdAt: DateTime.fromMillisecondsSinceEpoch(0),
          ),
        );

        final isMissing = exercise.id == 'missing';

        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: const Text('Карточка упражнения'),
            actions: [
              if (!isMissing)
                IconButton(
                  tooltip: exercise.isFavorite ? 'Убрать из избранного' : 'Добавить в избранное',
                  icon: Icon(exercise.isFavorite ? Icons.favorite : Icons.favorite_border),
                  onPressed: () => context.read<ExercisesCubit>().toggleFavorite(exercise.id),
                ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exercise.title, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(label: Text(muscleLabel(exercise.muscle))),
                    Chip(label: Text(equipmentLabel(exercise.equipment))),
                    Chip(label: Text(difficultyLabel(exercise.difficulty))),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: SingleChildScrollView(
                    child: Text(exercise.description),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
