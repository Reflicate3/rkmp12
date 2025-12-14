import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practice7/core/models/exercise.dart';

import '../../../../app_router.dart';
import '../../cubit/exercises_cubit.dart';
import '../../cubit/exercises_state.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final recent = state.recent.take(12).toList();
        final favorites = state.favorites;
        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: const Text('Прогресс'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Недавние добавления', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...recent.map(
                (exercise) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        exercise.title.isNotEmpty ? exercise.title.substring(0, 1).toUpperCase() : '?',
                      ),
                    ),
                    title: Text(exercise.title),
                    subtitle: Text(
                      '${_formatDate(exercise.createdAt)} / ${difficultyLabel(exercise.difficulty)}',
                    ),
                    trailing: IconButton(
                      icon: Icon(exercise.isFavorite ? Icons.favorite : Icons.favorite_border),
                      onPressed: () => context.read<ExercisesCubit>().toggleFavorite(exercise.id),
                    ),
                    onTap: () => context.pushNamed(
                      ExercisesRoute.detail.name,
                      pathParameters: {'id': exercise.id},
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Сейчас в избранном', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (favorites.isEmpty)
                const Text('Добавьте упражнения в избранное, чтобы видеть их здесь.')
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: favorites
                      .map(
                        (exercise) => Chip(
                          avatar: const Icon(Icons.favorite, size: 16, color: Colors.red),
                          label: Text(exercise.title),
                        ),
                      )
                      .toList(),
                ),
            ],
          ),
        );
      },
    );
  }
}

String _formatDate(DateTime date) {
  final months = [
    'янв',
    'фев',
    'мар',
    'апр',
    'май',
    'июн',
    'июл',
    'авг',
    'сен',
    'окт',
    'ноя',
    'дек',
  ];
  final month = months[date.month - 1];
  return '${date.day} $month ${date.year}';
}
