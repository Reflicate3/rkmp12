import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practice7/core/models/exercise.dart';

import '../../../../app_router.dart';
import '../../cubit/exercises_cubit.dart';
import '../../cubit/exercises_state.dart';

class ProgramsScreen extends StatelessWidget {
  const ProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final programs = _buildPrograms(state.allExercises);
        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: const Text('Типовые программы'),
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: programs.length,
            itemBuilder: (context, index) {
              final program = programs[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(program.icon, size: 40),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(program.title, style: Theme.of(context).textTheme.titleLarge),
                                Text(program.badge, style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(program.description),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: program.exercises
                            .map(
                              (exercise) => ActionChip(
                                label: Text(exercise.title),
                                onPressed: () => context.pushNamed(
                                  ExercisesRoute.detail.name,
                                  pathParameters: {'id': exercise.id},
                                ),
                              ),
                            )
                            .toList(),
                      ),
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

class _ProgramViewModel {
  final String title;
  final String description;
  final String badge;
  final IconData icon;
  final List<Exercise> exercises;

  const _ProgramViewModel({
    required this.title,
    required this.description,
    required this.badge,
    required this.icon,
    required this.exercises,
  });
}

List<_ProgramViewModel> _buildPrograms(List<Exercise> exercises) {
  final sorted = [...exercises]..sort((a, b) => a.createdAt.compareTo(b.createdAt));

  List<Exercise> pick(bool Function(Exercise) test, {int limit = 4}) {
    final result = sorted.where(test).take(limit).toList();
    if (result.length < limit) {
      final fallback = sorted.where((e) => !result.contains(e)).take(limit - result.length);
      result.addAll(fallback);
    }
    return result;
  }

  return [
    _ProgramViewModel(
      title: 'Силовая база',
      description: 'Подбор базовых упражнений со штангой и гантелями для роста силы.',
      badge: 'Штанга / Средний уровень',
      icon: Icons.fitness_center,
      exercises: pick((e) => e.equipment == Equipment.barbell || e.equipment == Equipment.dumbbell),
    ),
    _ProgramViewModel(
      title: 'Кор и баланс',
      description: 'Стабилизация корпуса, планки и тяги с акцентом на контроль.',
      badge: 'Кор / Подготовка',
      icon: Icons.self_improvement,
      exercises: pick((e) => e.muscle == MuscleGroup.core || e.equipment == Equipment.band),
    ),
    _ProgramViewModel(
      title: 'Домашний старт',
      description: 'Простые варианты с собственным весом для домашней тренировки.',
      badge: 'Без инвентаря',
      icon: Icons.home,
      exercises: pick((e) => e.equipment == Equipment.bodyweight),
    ),
    _ProgramViewModel(
      title: 'Спина сильнее',
      description: 'Тяги и гиперэкстензии для укрепления спины и осанки.',
      badge: 'Спина / Средний уровень',
      icon: Icons.back_hand,
      exercises: pick((e) => e.muscle == MuscleGroup.back),
    ),
  ];
}
