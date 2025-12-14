import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'app.dart';
import 'features/exercises/cubit/exercises_cubit.dart';
import 'features/exercises/data/datasources/local/exercise_local_data_source.dart';
import 'features/exercises/data/exercises_seed.dart';
import 'features/exercises/data/repositories/exercise_repository_impl.dart';
import 'features/exercises/domain/repositories/exercise_repository.dart';
import 'features/exercises/domain/usecases/add_exercise.dart';
import 'features/exercises/domain/usecases/get_exercise_by_id.dart';
import 'features/exercises/domain/usecases/remove_exercise.dart';
import 'features/exercises/domain/usecases/toggle_favorite.dart';
import 'features/exercises/domain/usecases/watch_exercises.dart';
import 'core/storage/secure_token_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.I;

Future<void> setupDI() async {
  final prefs = await SharedPreferences.getInstance();

  if (!getIt.isRegistered<ExerciseLocalDataSource>()) {
    final seed = seedExercises.map(ExerciseDto.fromDomain).toList();
    final source = await ExerciseLocalDataSource.create(prefs: prefs, initial: seed);
    getIt.registerSingleton<ExerciseLocalDataSource>(source);
  }
  if (!getIt.isRegistered<SecureTokenStorage>()) {
    getIt.registerLazySingleton<SecureTokenStorage>(() => SecureTokenStorage());
  }
  if (!getIt.isRegistered<ExerciseRepository>()) {
    getIt.registerLazySingleton<ExerciseRepository>(() => ExerciseRepositoryImpl(getIt()));
  }
  if (!getIt.isRegistered<WatchExercisesUseCase>()) {
    getIt.registerLazySingleton<WatchExercisesUseCase>(() => WatchExercisesUseCase(getIt()));
  }
  if (!getIt.isRegistered<GetExerciseByIdUseCase>()) {
    getIt.registerLazySingleton<GetExerciseByIdUseCase>(() => GetExerciseByIdUseCase(getIt()));
  }
  if (!getIt.isRegistered<AddExerciseUseCase>()) {
    getIt.registerLazySingleton<AddExerciseUseCase>(() => AddExerciseUseCase(getIt()));
  }
  if (!getIt.isRegistered<RemoveExerciseUseCase>()) {
    getIt.registerLazySingleton<RemoveExerciseUseCase>(() => RemoveExerciseUseCase(getIt()));
  }
  if (!getIt.isRegistered<ToggleFavoriteUseCase>()) {
    getIt.registerLazySingleton<ToggleFavoriteUseCase>(() => ToggleFavoriteUseCase(getIt()));
  }
  if (!getIt.isRegistered<ExercisesCubit>()) {
    getIt.registerFactory<ExercisesCubit>(
      () => ExercisesCubit(
        watchExercises: getIt(),
        addExercise: getIt(),
        removeExercise: getIt(),
        toggleFavorite: getIt(),
        getExerciseById: getIt(),
      ),
    );
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDI();
  runApp(const MyApp());
}
