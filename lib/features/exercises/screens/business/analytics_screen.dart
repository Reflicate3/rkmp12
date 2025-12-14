import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practice7/core/models/exercise.dart';

import '../../cubit/exercises_cubit.dart';
import '../../cubit/exercises_state.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final total = state.allExercises.length;
        final favorites = state.favorites.length;
        final lastAdded = state.recent.isEmpty ? null : state.recent.first.createdAt;
        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: const Text('Аналитика'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  title: Text('Всего упражнений: $total'),
                  subtitle: Text('Избранное: $favorites'),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('Последнее добавление'),
                      Text(
                        lastAdded != null ? _date(lastAdded) : '—',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Распределение по мышцам', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...state.groupedByMuscle.entries.map(
                (entry) => _AnalyticsTile(
                  label: muscleLabel(entry.key),
                  value: entry.value.length,
                  total: total,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 16),
              Text('Оборудование', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...state.groupedByEquipment.entries.map(
                (entry) => _AnalyticsTile(
                  label: equipmentLabel(entry.key),
                  value: entry.value.length,
                  total: total,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 16),
              Text('Сложность', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: Difficulty.values
                    .map(
                      (difficulty) => Chip(
                        avatar: CircleAvatar(
                          child: Text(
                            state.groupedByDifficulty[difficulty]?.length.toString() ?? '0',
                          ),
                        ),
                        label: Text(difficultyLabel(difficulty)),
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

class _AnalyticsTile extends StatelessWidget {
  final String label;
  final int value;
  final int total;
  final Color color;

  const _AnalyticsTile({
    required this.label,
    required this.value,
    required this.total,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : value / total;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label),
              Text('$value'),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              color: color,
              backgroundColor: color.withValues(alpha: 0.2),
            ),
          ),
        ],
      ),
    );
  }
}

String _date(DateTime date) => '${date.day.toString().padLeft(2, '0')}.'
    '${date.month.toString().padLeft(2, '0')}.'
    '${date.year}';
