import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app_router.dart';
import '../cubit/exercises_cubit.dart';
import '../cubit/exercises_state.dart';
import '../widgets/scope_badge.dart';
import 'exercises_list_screen.dart';

class ExercisesContainer extends StatelessWidget {
  const ExercisesContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercisesCubit, ExercisesState>(
      builder: (context, state) {
        final cubit = context.read<ExercisesCubit>();
        return Stack(
          children: [
            ExercisesListScreen(
              items: state.visibleExercises,
              query: state.query,
              selectedDifficulties: state.selectedDifficulties,
              selectedEquipment: state.selectedEquipment,
              selectedMuscle: state.selectedMuscle,
              filtersExpanded: state.filtersExpanded,
              onSearch: cubit.updateQuery,
              onToggleDifficulty: cubit.toggleDifficulty,
              onToggleEquipment: cubit.toggleEquipment,
              onSelectMuscle: cubit.selectMuscle,
              onAddTap: () => context.pushNamed(ExercisesRoute.add.name),
              onDelete: cubit.removeExercise,
              onToggleFavorite: cubit.toggleFavorite,
              onOpenDetail: (id) => context.pushNamed(
                ExercisesRoute.detail.name,
                pathParameters: {'id': id},
              ),
              onToggleFilters: cubit.toggleFilters,
              onOpenFavorites: () => context.pushNamed(ExercisesRoute.favorites.name),
              onOpenAbout: () => context.pushNamed(ExercisesRoute.about.name),
              onOpenGallery: () => context.pushNamed(ExercisesRoute.gallery.name),
              onOpenRouteMap: () => context.pushNamed(ExercisesRoute.routeMap.name),
              onOpenPrograms: () => context.pushNamed(ExercisesRoute.programs.name),
              onOpenPlanner: () => context.pushNamed(ExercisesRoute.planner.name),
              onOpenAnalytics: () => context.pushNamed(ExercisesRoute.analytics.name),
              onOpenProgress: () => context.pushNamed(ExercisesRoute.progress.name),
            ),
            const IgnorePointer(
              ignoring: true,
              child: SafeArea(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: ScopeTinyBadge(),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
