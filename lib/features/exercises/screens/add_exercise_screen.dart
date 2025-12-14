import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practice7/core/models/exercise.dart';

import '../cubit/exercises_cubit.dart';

class AddExerciseScreen extends StatefulWidget {
  const AddExerciseScreen({super.key});

  @override
  State<AddExerciseScreen> createState() => _AddExerciseScreenState();
}

class _AddExerciseScreenState extends State<AddExerciseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();

  MuscleGroup _muscle = MuscleGroup.chest;
  Equipment _equipment = Equipment.bodyweight;
  Difficulty _difficulty = Difficulty.beginner;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState?.validate() != true) return;
    context.read<ExercisesCubit>().addExercise(
          title: _title.text.trim(),
          description: _description.text.trim(),
          muscle: _muscle,
          equipment: _equipment,
          difficulty: _difficulty,
        );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: const Text('Новое упражнение'),
        actions: [
          IconButton(
            tooltip: 'Сохранить',
            onPressed: _save,
            icon: const Icon(Icons.check),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'Название',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              validator: (value) => (value == null || value.trim().isEmpty) ? 'Введите название' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<MuscleGroup>(
              initialValue: _muscle,
              decoration: const InputDecoration(
                labelText: 'Целевая мышечная группа',
                border: OutlineInputBorder(),
              ),
              items: MuscleGroup.values
                  .map(
                    (muscle) => DropdownMenuItem(
                      value: muscle,
                      child: Text(muscleLabel(muscle)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _muscle = value ?? _muscle),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Equipment>(
              initialValue: _equipment,
              decoration: const InputDecoration(
                labelText: 'Оборудование',
                border: OutlineInputBorder(),
              ),
              items: Equipment.values
                  .map(
                    (equipment) => DropdownMenuItem(
                      value: equipment,
                      child: Text(equipmentLabel(equipment)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _equipment = value ?? _equipment),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Difficulty>(
              initialValue: _difficulty,
              decoration: const InputDecoration(
                labelText: 'Сложность',
                border: OutlineInputBorder(),
              ),
              items: Difficulty.values
                  .map(
                    (difficulty) => DropdownMenuItem(
                      value: difficulty,
                      child: Text(difficultyLabel(difficulty)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _difficulty = value ?? _difficulty),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _description,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Описание',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (value) => (value == null || value.trim().isEmpty) ? 'Добавьте описание' : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.check),
              label: const Text('Сохранить'),
            ),
          ],
        ),
      ),
    );
  }
}
