import 'dart:async';
import 'dart:convert';

import 'package:practice7/core/models/exercise.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ExerciseDto {
  final String id;
  final String title;
  final MuscleGroup muscle;
  final Equipment equipment;
  final Difficulty difficulty;
  final String description;
  final bool isFavorite;
  final DateTime createdAt;

  const ExerciseDto({
    required this.id,
    required this.title,
    required this.muscle,
    required this.equipment,
    required this.difficulty,
    required this.description,
    required this.isFavorite,
    required this.createdAt,
  });

  Exercise toDomain() => Exercise(
        id: id,
        title: title,
        muscle: muscle,
        equipment: equipment,
        difficulty: difficulty,
        description: description,
        isFavorite: isFavorite,
        createdAt: createdAt,
      );

  factory ExerciseDto.fromDomain(Exercise exercise) => ExerciseDto(
        id: exercise.id,
        title: exercise.title,
        muscle: exercise.muscle,
        equipment: exercise.equipment,
        difficulty: exercise.difficulty,
        description: exercise.description,
        isFavorite: exercise.isFavorite,
        createdAt: exercise.createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'muscle': muscle.name,
        'equipment': equipment.name,
        'difficulty': difficulty.name,
        'description': description,
        'isFavorite': isFavorite,
        'createdAt': createdAt.toIso8601String(),
      };

  factory ExerciseDto.fromJson(Map<String, dynamic> json) => ExerciseDto(
        id: json['id'] as String,
        title: json['title'] as String,
        muscle: MuscleGroup.values.byName(json['muscle'] as String),
        equipment: Equipment.values.byName(json['equipment'] as String),
        difficulty: Difficulty.values.byName(json['difficulty'] as String),
        description: json['description'] as String,
        isFavorite: json['isFavorite'] as bool,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

class ExerciseLocalDataSource {
  static const _storageKey = 'exercise_cache_v1';

  ExerciseLocalDataSource._(this._prefs, List<ExerciseDto> initial)
      : _items = List<ExerciseDto>.from(initial) {
    _emit();
  }

  static Future<ExerciseLocalDataSource> create({
    required SharedPreferences prefs,
    List<ExerciseDto>? initial,
  }) async {
    final items = <ExerciseDto>[];
    final raw = prefs.getString(_storageKey);
    if (raw != null) {
      try {
        final decoded = jsonDecode(raw) as List<dynamic>;
        for (final entry in decoded) {
          if (entry is Map<String, dynamic>) {
            items.add(ExerciseDto.fromJson(entry));
          } else if (entry is Map) {
            items.add(ExerciseDto.fromJson(Map<String, dynamic>.from(entry)));
          }
        }
      } catch (_) {
        // игнорируем поврежденный кэш и упадем на сидовые данные
      }
    }

    if (items.isEmpty && initial != null) {
      items.addAll(initial);
      await prefs.setString(
        _storageKey,
        jsonEncode(items.map((e) => e.toJson()).toList()),
      );
    }

    return ExerciseLocalDataSource._(prefs, items);
  }

  final SharedPreferences _prefs;
  final List<ExerciseDto> _items;
  final StreamController<List<ExerciseDto>> _controller = StreamController<List<ExerciseDto>>.broadcast();

  Stream<List<ExerciseDto>> watchAll() {
    Future.microtask(_emit);
    return _controller.stream;
  }

  Future<List<ExerciseDto>> fetchAll() async => List<ExerciseDto>.unmodifiable(_items);

  Future<ExerciseDto?> getById(String id) async {
    try {
      return _items.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> add(ExerciseDto dto) async {
    _items.insert(0, dto);
    await _persist();
  }

  Future<void> remove(String id) async {
    _items.removeWhere((item) => item.id == id);
    await _persist();
  }

  Future<void> toggleFavorite(String id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) return;
    final current = _items[index];
    _items[index] = ExerciseDto(
      id: current.id,
      title: current.title,
      muscle: current.muscle,
      equipment: current.equipment,
      difficulty: current.difficulty,
      description: current.description,
      isFavorite: !current.isFavorite,
      createdAt: current.createdAt,
    );
    await _persist();
  }

  void dispose() {
    _controller.close();
  }

  Future<void> _persist() async {
    _emit();
    await _prefs.setString(
      _storageKey,
      jsonEncode(_items.map((e) => e.toJson()).toList()),
    );
  }

  void _emit() {
    _controller.add(List<ExerciseDto>.unmodifiable(_items));
  }
}
