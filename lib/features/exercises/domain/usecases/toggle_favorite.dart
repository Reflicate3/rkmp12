import '../repositories/exercise_repository.dart';

class ToggleFavoriteUseCase {
  final ExerciseRepository _repository;

  const ToggleFavoriteUseCase(this._repository);

  Future<void> call(String id) => _repository.toggleFavorite(id);
}
