import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/exercises_cubit.dart';
import '../cubit/exercises_state.dart';

class ScopeTinyBadge extends StatelessWidget {
  const ScopeTinyBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final total = state.allExercises.length;
        final favorites = state.favorites.length;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            'Всего: $total / Избранное: $favorites',
            style: const TextStyle(fontSize: 11, color: Colors.white, height: 1.0),
          ),
        );
      },
    );
  }
}
