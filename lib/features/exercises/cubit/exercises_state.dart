import 'package:equatable/equatable.dart';
import 'package:practice7/core/models/exercise.dart';

class ExercisesState extends Equatable {
  final List<Exercise> allExercises;
  final List<Exercise> visibleExercises;
  final String query;
  final Set<Difficulty> selectedDifficulties;
  final Set<Equipment> selectedEquipment;
  final MuscleGroup? selectedMuscle;
  final bool filtersExpanded;

  const ExercisesState({
    required this.allExercises,
    required this.visibleExercises,
    required this.query,
    required this.selectedDifficulties,
    required this.selectedEquipment,
    required this.selectedMuscle,
    required this.filtersExpanded,
  });

  factory ExercisesState.initial(List<Exercise> items) {
    final snapshot = List<Exercise>.unmodifiable(items);
    return ExercisesState(
      allExercises: snapshot,
      visibleExercises: snapshot,
      query: '',
      selectedDifficulties: const <Difficulty>{},
      selectedEquipment: const <Equipment>{},
      selectedMuscle: null,
      filtersExpanded: false,
    );
  }

  ExercisesState copyWith({
    List<Exercise>? allExercises,
    List<Exercise>? visibleExercises,
    String? query,
    Set<Difficulty>? selectedDifficulties,
    Set<Equipment>? selectedEquipment,
    MuscleGroup? selectedMuscle,
    bool? filtersExpanded,
    bool overrideMuscle = false,
  }) {
    final nextAll = allExercises ?? this.allExercises;
    final nextVisible = visibleExercises ?? this.visibleExercises;
    return ExercisesState(
      allExercises: List<Exercise>.unmodifiable(nextAll),
      visibleExercises: List<Exercise>.unmodifiable(nextVisible),
      query: query ?? this.query,
      selectedDifficulties: selectedDifficulties != null
          ? Set<Difficulty>.unmodifiable(selectedDifficulties)
          : this.selectedDifficulties,
      selectedEquipment: selectedEquipment != null
          ? Set<Equipment>.unmodifiable(selectedEquipment)
          : this.selectedEquipment,
      selectedMuscle: overrideMuscle ? selectedMuscle : (selectedMuscle ?? this.selectedMuscle),
      filtersExpanded: filtersExpanded ?? this.filtersExpanded,
    );
  }

  @override
  List<Object?> get props => [
        allExercises,
        visibleExercises,
        query,
        filtersExpanded,
        selectedMuscle,
        _difficultyKey,
        _equipmentKey,
      ];

  String get _difficultyKey {
    final items = selectedDifficulties.map((e) => e.name).toList()..sort();
    return items.join('_');
  }

  String get _equipmentKey {
    final items = selectedEquipment.map((e) => e.name).toList()..sort();
    return items.join('_');
  }
}

extension ExercisesStateAnalytics on ExercisesState {
  List<Exercise> get favorites =>
      List<Exercise>.unmodifiable(allExercises.where((e) => e.isFavorite));

  List<Exercise> get recent => List<Exercise>.unmodifiable(
        [...allExercises]..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
      );

  Map<MuscleGroup, List<Exercise>> get groupedByMuscle =>
      _groupBy(allExercises, (Exercise e) => e.muscle);

  Map<Equipment, List<Exercise>> get groupedByEquipment =>
      _groupBy(allExercises, (Exercise e) => e.equipment);

  Map<Difficulty, List<Exercise>> get groupedByDifficulty =>
      _groupBy(allExercises, (Exercise e) => e.difficulty);
}

Map<K, List<Exercise>> _groupBy<K>(Iterable<Exercise> source, K Function(Exercise) selector) {
  final map = <K, List<Exercise>>{};
  for (final item in source) {
    final key = selector(item);
    map.putIfAbsent(key, () => <Exercise>[]).add(item);
  }
  return map;
}
