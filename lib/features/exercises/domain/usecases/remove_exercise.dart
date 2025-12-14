import '../repositories/exercise_repository.dart';

class RemoveExerciseUseCase {
  final ExerciseRepository _repository;

  const RemoveExerciseUseCase(this._repository);

  Future<void> call(String id) => _repository.remove(id);
}
