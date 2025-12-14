import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice7/core/models/exercise.dart';

import '../domain/repositories/exercise_repository.dart';
import '../domain/usecases/add_exercise.dart';
import '../domain/usecases/get_exercise_by_id.dart';
import '../domain/usecases/remove_exercise.dart';
import '../domain/usecases/toggle_favorite.dart';
import '../domain/usecases/watch_exercises.dart';
import 'exercises_state.dart';

class ExercisesCubit extends Cubit<ExercisesState> {
  ExercisesCubit({
    required WatchExercisesUseCase watchExercises,
    required AddExerciseUseCase addExercise,
    required RemoveExerciseUseCase removeExercise,
    required ToggleFavoriteUseCase toggleFavorite,
    required GetExerciseByIdUseCase getExerciseById,
  })  : _watchExercises = watchExercises,
        _addExercise = addExercise,
        _removeExercise = removeExercise,
        _toggleFavorite = toggleFavorite,
        _getExerciseById = getExerciseById,
        super(ExercisesState.initial(const [])) {
    _subscription = _watchExercises().listen((items) {
      _emitWithFilters(allExercises: List<Exercise>.unmodifiable(items));
    });
  }

  final WatchExercisesUseCase _watchExercises;
  final AddExerciseUseCase _addExercise;
  final RemoveExerciseUseCase _removeExercise;
  final ToggleFavoriteUseCase _toggleFavorite;
  final GetExerciseByIdUseCase _getExerciseById;
  StreamSubscription<List<Exercise>>? _subscription;

  void updateQuery(String value) {
    final trimmed = value.trim();
    _emitWithFilters(query: trimmed);
  }

  void toggleDifficulty(Difficulty difficulty) {
    final next = <Difficulty>{...state.selectedDifficulties};
    if (!next.add(difficulty)) {
      next.remove(difficulty);
    }
    _emitWithFilters(selectedDifficulties: next);
  }

  void toggleEquipment(Equipment equipment) {
    final next = <Equipment>{...state.selectedEquipment};
    if (!next.add(equipment)) {
      next.remove(equipment);
    }
    _emitWithFilters(selectedEquipment: next);
  }

  void selectMuscle(MuscleGroup? muscle) {
    _emitWithFilters(selectedMuscle: muscle, overrideMuscle: true);
  }

  void toggleFilters() {
    emit(state.copyWith(filtersExpanded: !state.filtersExpanded, visibleExercises: state.visibleExercises));
  }

  Future<void> removeExercise(String id) => _removeExercise(id);

  Future<void> toggleFavorite(String id) => _toggleFavorite(id);

  Future<void> addExercise({
    required String title,
    required String description,
    required MuscleGroup muscle,
    required Equipment equipment,
    required Difficulty difficulty,
  }) {
    return _addExercise(
      AddExercisePayload(
        title: title,
        description: description,
        muscle: muscle,
        equipment: equipment,
        difficulty: difficulty,
      ),
    );
  }

  Future<Exercise?> byId(String id) => _getExerciseById(id);

  void _emitWithFilters({
    List<Exercise>? allExercises,
    String? query,
    Set<Difficulty>? selectedDifficulties,
    Set<Equipment>? selectedEquipment,
    MuscleGroup? selectedMuscle,
    bool overrideMuscle = false,
  }) {
    final nextAll = allExercises ?? state.allExercises;
    final nextQuery = query ?? state.query;
    final nextDiff = selectedDifficulties ?? state.selectedDifficulties;
    final nextEquip = selectedEquipment ?? state.selectedEquipment;
    final nextMuscle = overrideMuscle ? selectedMuscle : (selectedMuscle ?? state.selectedMuscle);

    final filtered = List<Exercise>.unmodifiable(
      nextAll.where((exercise) {
        final matchesQuery = nextQuery.isEmpty ||
            exercise.title.toLowerCase().contains(nextQuery.toLowerCase()) ||
            exercise.description.toLowerCase().contains(nextQuery.toLowerCase());
        final matchesDiff = nextDiff.isEmpty || nextDiff.contains(exercise.difficulty);
        final matchesEquip = nextEquip.isEmpty || nextEquip.contains(exercise.equipment);
        final matchesMuscle = nextMuscle == null || nextMuscle == exercise.muscle;
        return matchesQuery && matchesDiff && matchesEquip && matchesMuscle;
      }),
    );

    emit(
      state.copyWith(
        allExercises: nextAll,
        query: nextQuery,
        selectedDifficulties: nextDiff,
        selectedEquipment: nextEquip,
        selectedMuscle: nextMuscle,
        overrideMuscle: true,
        visibleExercises: filtered,
      ),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
