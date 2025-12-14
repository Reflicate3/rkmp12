import 'package:practice7/core/models/exercise.dart';

import '../../domain/repositories/exercise_repository.dart';
import '../datasources/local/exercise_local_data_source.dart';

class ExerciseRepositoryImpl implements ExerciseRepository {
  final ExerciseLocalDataSource _local;

  ExerciseRepositoryImpl(this._local);

  @override
  Stream<List<Exercise>> watchAll() =>
      _local.watchAll().map((items) => items.map((dto) => dto.toDomain()).toList());

  @override
  Future<List<Exercise>> fetchAll() async {
    final items = await _local.fetchAll();
    return items.map((dto) => dto.toDomain()).toList();
  }

  @override
  Future<Exercise?> getById(String id) async {
    final dto = await _local.getById(id);
    return dto?.toDomain();
  }

  @override
  Future<void> add(AddExercisePayload payload) async {
    final dto = ExerciseDto(
      id: 'ex_${DateTime.now().microsecondsSinceEpoch}',
      title: payload.title,
      muscle: payload.muscle,
      equipment: payload.equipment,
      difficulty: payload.difficulty,
      description: payload.description,
      isFavorite: false,
      createdAt: DateTime.now(),
    );
    await _local.add(dto);
  }

  @override
  Future<void> remove(String id) => _local.remove(id);

  @override
  Future<void> toggleFavorite(String id) => _local.toggleFavorite(id);
}
