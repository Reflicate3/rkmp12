import 'package:flutter/material.dart';
import 'package:practice7/core/models/exercise.dart';

import '../widgets/difficulty_chips.dart';
import '../widgets/equipment_chips.dart';
import '../widgets/exercise_card.dart';
import '../widgets/muscle_chips.dart';
import '../widgets/search_field.dart';

class ExercisesListScreen extends StatelessWidget {
  final List<Exercise> items;
  final String query;
  final Set<Difficulty> selectedDifficulties;
  final Set<Equipment> selectedEquipment;
  final MuscleGroup? selectedMuscle;
  final bool filtersExpanded;
  final ValueChanged<String> onSearch;
  final ValueChanged<Difficulty> onToggleDifficulty;
  final ValueChanged<Equipment> onToggleEquipment;
  final ValueChanged<MuscleGroup?> onSelectMuscle;
  final VoidCallback onAddTap;
  final ValueChanged<String> onDelete;
  final ValueChanged<String> onToggleFavorite;
  final ValueChanged<String> onOpenDetail;
  final VoidCallback onToggleFilters;
  final VoidCallback onOpenFavorites;
  final VoidCallback onOpenAbout;
  final VoidCallback onOpenGallery;
  final VoidCallback onOpenRouteMap;
  final VoidCallback onOpenPrograms;
  final VoidCallback onOpenPlanner;
  final VoidCallback onOpenAnalytics;
  final VoidCallback onOpenProgress;

  const ExercisesListScreen({
    super.key,
    required this.items,
    required this.query,
    required this.selectedDifficulties,
    required this.selectedEquipment,
    required this.selectedMuscle,
    required this.filtersExpanded,
    required this.onSearch,
    required this.onToggleDifficulty,
    required this.onToggleEquipment,
    required this.onSelectMuscle,
    required this.onAddTap,
    required this.onDelete,
    required this.onToggleFavorite,
    required this.onOpenDetail,
    required this.onToggleFilters,
    required this.onOpenFavorites,
    required this.onOpenAbout,
    required this.onOpenGallery,
    required this.onOpenRouteMap,
    required this.onOpenPrograms,
    required this.onOpenPlanner,
    required this.onOpenAnalytics,
    required this.onOpenProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог упражнений'),
        actions: [
          IconButton(
            tooltip: filtersExpanded ? 'Скрыть фильтры' : 'Показать фильтры',
            onPressed: onToggleFilters,
            icon: Icon(filtersExpanded ? Icons.expand_less : Icons.tune),
          ),
          IconButton(
            tooltip: 'Галерея',
            onPressed: onOpenGallery,
            icon: const Icon(Icons.photo_library),
          ),
          IconButton(
            tooltip: 'Избранное',
            onPressed: onOpenFavorites,
            icon: const Icon(Icons.favorite),
          ),
          IconButton(
            tooltip: 'О приложении',
            onPressed: onOpenAbout,
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onAddTap,
        icon: const Icon(Icons.add),
        label: const Text('Добавить упражнение'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchField(value: query, onChanged: onSearch),
            const SizedBox(height: 12),
            AnimatedCrossFade(
              crossFadeState: filtersExpanded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              duration: const Duration(milliseconds: 200),
              firstChild: _FiltersBlock(
                selectedMuscle: selectedMuscle,
                onSelectMuscle: onSelectMuscle,
                selectedDifficulties: selectedDifficulties,
                onToggleDifficulty: onToggleDifficulty,
                selectedEquipment: selectedEquipment,
                onToggleEquipment: onToggleEquipment,
              ),
              secondChild: const SizedBox.shrink(),
            ),
            const SizedBox(height: 12),
            _BusinessMenu(
              shortcuts: [
                _BusinessShortcut(
                  title: 'Карта маршрутов',
                  description: 'Схема экранов и названий маршрутов в GoRouter.',
                  icon: Icons.alt_route,
                  onTap: onOpenRouteMap,
                ),
                _BusinessShortcut(
                  title: 'Программы',
                  description: 'Подборка упражнений по темам: база, без инвентаря, для дома.',
                  icon: Icons.view_timeline,
                  onTap: onOpenPrograms,
                ),
                _BusinessShortcut(
                  title: 'Планировщик',
                  description: 'Пример недельного плана с быстрыми переходами в детали.',
                  icon: Icons.calendar_month,
                  onTap: onOpenPlanner,
                ),
                _BusinessShortcut(
                  title: 'Аналитика',
                  description: 'Краткая статистика по коллекции и избранному.',
                  icon: Icons.analytics,
                  onTap: onOpenAnalytics,
                ),
                _BusinessShortcut(
                  title: 'Прогресс',
                  description: 'Недавно добавленные упражнения и быстрый список избранного.',
                  icon: Icons.trending_up,
                  onTap: onOpenProgress,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: items.isEmpty
                  ? const _EmptyStub()
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final exercise = items[index];
                        return Dismissible(
                          key: ValueKey('exercise_${exercise.id}'),
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          secondaryBackground: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (_) => onDelete(exercise.id),
                          child: ExerciseCard(
                            item: exercise,
                            onToggleFavorite: () => onToggleFavorite(exercise.id),
                            onTap: () => onOpenDetail(exercise.id),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FiltersBlock extends StatelessWidget {
  final MuscleGroup? selectedMuscle;
  final ValueChanged<MuscleGroup?> onSelectMuscle;
  final Set<Difficulty> selectedDifficulties;
  final ValueChanged<Difficulty> onToggleDifficulty;
  final Set<Equipment> selectedEquipment;
  final ValueChanged<Equipment> onToggleEquipment;

  const _FiltersBlock({
    required this.selectedMuscle,
    required this.onSelectMuscle,
    required this.selectedDifficulties,
    required this.onToggleDifficulty,
    required this.selectedEquipment,
    required this.onToggleEquipment,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Группа мышц', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        MuscleChips(selected: selectedMuscle, onChanged: onSelectMuscle),
        const SizedBox(height: 12),
        Text('Сложность', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        DifficultyChips(selected: selectedDifficulties, onToggle: onToggleDifficulty),
        const SizedBox(height: 12),
        Text('Оборудование', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        EquipmentChips(selected: selectedEquipment, onToggle: onToggleEquipment),
      ],
    );
  }
}

class _EmptyStub extends StatelessWidget {
  const _EmptyStub();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off, size: 48),
          const SizedBox(height: 8),
          Text('По запросу ничего не найдено.', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          const Text('Попробуйте скорректировать фильтры или очистить поиск.'),
        ],
      ),
    );
  }
}

class _BusinessMenu extends StatelessWidget {
  final List<_BusinessShortcut> shortcuts;

  const _BusinessMenu({required this.shortcuts});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Учебные разделы', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: shortcuts.map((shortcut) => _BusinessCard(shortcut: shortcut)).toList(),
        ),
      ],
    );
  }
}

class _BusinessShortcut {
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback onTap;

  const _BusinessShortcut({
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
  });
}

class _BusinessCard extends StatelessWidget {
  final _BusinessShortcut shortcut;

  const _BusinessCard({required this.shortcut});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Material(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: shortcut.onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(shortcut.icon, size: 28),
                const SizedBox(height: 12),
                Text(
                  shortcut.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  shortcut.description,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
