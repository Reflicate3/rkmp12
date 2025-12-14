import 'package:practice7/core/models/exercise.dart';

import '../repositories/exercise_repository.dart';

class WatchExercisesUseCase {
  final ExerciseRepository _repository;

  const WatchExercisesUseCase(this._repository);

  Stream<List<Exercise>> call() => _repository.watchAll();
}
