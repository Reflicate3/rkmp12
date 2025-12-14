import 'package:practice7/core/models/exercise.dart';

import '../repositories/exercise_repository.dart';

class GetExerciseByIdUseCase {
  final ExerciseRepository _repository;

  const GetExerciseByIdUseCase(this._repository);

  Future<Exercise?> call(String id) => _repository.getById(id);
}
