import 'package:practice7/core/models/exercise.dart';

class AddExercisePayload {
  final String title;
  final String description;
  final MuscleGroup muscle;
  final Equipment equipment;
  final Difficulty difficulty;

  const AddExercisePayload({
    required this.title,
    required this.description,
    required this.muscle,
    required this.equipment,
    required this.difficulty,
  });
}

abstract class ExerciseRepository {
  Stream<List<Exercise>> watchAll();
  Future<List<Exercise>> fetchAll();
  Future<Exercise?> getById(String id);
  Future<void> add(AddExercisePayload payload);
  Future<void> remove(String id);
  Future<void> toggleFavorite(String id);
}
