import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practice7/core/models/exercise.dart';

import '../../../../app_router.dart';
import '../../cubit/exercises_cubit.dart';
import '../../cubit/exercises_state.dart';

class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final plan = _buildWeeklyPlan(state.allExercises);
        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: const Text('План тренировок'),
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: plan.length,
            itemBuilder: (context, index) {
              final day = plan[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(day.icon),
                          const SizedBox(width: 12),
                          Text(day.title, style: Theme.of(context).textTheme.titleLarge),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...day.exercises.map(
                        (exercise) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(exercise.title),
                          subtitle: Text(
                            '${muscleLabel(exercise.muscle)} / ${difficultyLabel(exercise.difficulty)}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.arrow_forward),
                            onPressed: () => context.pushNamed(
                              ExercisesRoute.detail.name,
                              pathParameters: {'id': exercise.id},
                            ),
                          ),
                        ),
                      ),
                      if (day.exercises.isEmpty)
                        const Text('Пока нет подходящих упражнений.'),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _PlannedDay {
  final String title;
  final IconData icon;
  final List<Exercise> exercises;

  _PlannedDay({
    required this.title,
    required this.icon,
    required this.exercises,
  });
}

List<_PlannedDay> _buildWeeklyPlan(List<Exercise> exercises) {
  final definitions = <({String title, IconData icon, List<MuscleGroup> targets})>[
    (title: 'День 1: Грудь и плечи', icon: Icons.looks_one, targets: [MuscleGroup.chest, MuscleGroup.shoulders]),
    (title: 'День 2: Спина', icon: Icons.looks_two, targets: [MuscleGroup.back]),
    (title: 'День 3: Ноги', icon: Icons.looks_3, targets: [MuscleGroup.legs]),
    (title: 'День 4: Кор и стабилизация', icon: Icons.looks_4, targets: [MuscleGroup.core]),
    (title: 'День 5: Руки', icon: Icons.looks_5, targets: [MuscleGroup.arms]),
    (title: 'День 6: Всё тело', icon: Icons.looks_6, targets: [MuscleGroup.fullBody]),
    (title: 'День 7: Восстановление', icon: Icons.weekend, targets: [MuscleGroup.core]),
  ];

  List<Exercise> pick(List<MuscleGroup> targets, {int limit = 3}) {
    final buffer = <Exercise>[];
    for (final target in targets) {
      buffer.addAll(exercises.where((e) => e.muscle == target));
    }
    final unique = <Exercise>[];
    for (final exercise in buffer) {
      if (!unique.contains(exercise)) {
        unique.add(exercise);
      }
      if (unique.length == limit) break;
    }
    if (unique.length < limit) {
      unique.addAll(
        exercises.where((e) => !unique.contains(e)).take(limit - unique.length),
      );
    }
    return unique.take(limit).toList();
  }

  return definitions
      .map(
        (definition) => _PlannedDay(
          title: definition.title,
          icon: definition.icon,
          exercises: pick(definition.targets),
        ),
      )
      .toList();
}
