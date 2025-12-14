import '../repositories/exercise_repository.dart';

class AddExerciseUseCase {
  final ExerciseRepository _repository;

  const AddExerciseUseCase(this._repository);

  Future<void> call(AddExercisePayload payload) => _repository.add(payload);
}
