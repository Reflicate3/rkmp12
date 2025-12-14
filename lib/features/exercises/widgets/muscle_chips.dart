import 'package:flutter/material.dart';
import 'package:practice7/core/models/exercise.dart';

class MuscleChips extends StatelessWidget {
  final MuscleGroup? selected;
  final ValueChanged<MuscleGroup?> onChanged;

  const MuscleChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final options = <MuscleGroup?>[null, ...MuscleGroup.values];
    return Wrap(
      spacing: 8,
      children: options.map((muscle) {
        final isSelected = muscle == selected;
        return ChoiceChip(
          key: ValueKey('muscle_${muscle?.name ?? 'all'}'),
          label: Text(muscle == null ? 'Все группы' : muscleLabel(muscle)),
          selected: isSelected,
          onSelected: (_) => onChanged(muscle),
        );
      }).toList(),
    );
  }
}
