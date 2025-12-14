import 'package:practice7/core/models/exercise.dart';

final List<Exercise> seedExercises = [
  Exercise(
    id: 'ex_${1001}',
    title: 'Отжимания',
    muscle: MuscleGroup.chest,
    equipment: Equipment.bodyweight,
    difficulty: Difficulty.beginner,
    description:
        'Базовое упражнение для грудных мышц и трицепсов. Держите корпус прямым, локти под углом ~45° и контролируйте движение.',
    createdAt: DateTime.now().subtract(const Duration(days: 8)),
  ),
  Exercise(
    id: 'ex_${1002}',
    title: 'Жим лёжа со штангой',
    muscle: MuscleGroup.chest,
    equipment: Equipment.barbell,
    difficulty: Difficulty.intermediate,
    description:
        'Классический жим на силу. Следите за сведением лопаток, устойчивыми ногами и равномерным подъёмом грифа.',
    createdAt: DateTime.now().subtract(const Duration(days: 6)),
  ),
  Exercise(
    id: 'ex_${1003}',
    title: 'Жим гантелей на скамье',
    muscle: MuscleGroup.chest,
    equipment: Equipment.dumbbell,
    difficulty: Difficulty.intermediate,
    description:
        'Гибкий вариант жима: амплитуда больше, помогает развить стабилизаторы и баланс силы между сторонами.',
    createdAt: DateTime.now().subtract(const Duration(days: 10)),
  ),
  Exercise(
    id: 'ex_${1004}',
    title: 'Разводка гантелей лёжа',
    muscle: MuscleGroup.chest,
    equipment: Equipment.dumbbell,
    difficulty: Difficulty.beginner,
    description:
        'Изолирующее движение на грудь. Чуть согнутые локти, ладони смотрят друг на друга, движение в плавном темпе.',
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
  ),
  Exercise(
    id: 'ex_${1005}',
    title: 'Тяга штанги в наклоне',
    muscle: MuscleGroup.back,
    equipment: Equipment.barbell,
    difficulty: Difficulty.advanced,
    description:
        'Мощная базовая тяга на спину. Угол корпуса ~45°, спина прямая, тяните локтями назад, не округляя поясницу.',
    createdAt: DateTime.now().subtract(const Duration(days: 11)),
  ),
  Exercise(
    id: 'ex_${1006}',
    title: 'Тяга верхнего блока к груди',
    muscle: MuscleGroup.back,
    equipment: Equipment.machine,
    difficulty: Difficulty.beginner,
    description:
        'Вертикальная тяга для широчайших. Фиксируйте корпус, тяните к верхней части груди, не бросайте вес.',
    createdAt: DateTime.now().subtract(const Duration(days: 4)),
  ),
  Exercise(
    id: 'ex_${1007}',
    title: 'Тяга гантели к поясу',
    muscle: MuscleGroup.back,
    equipment: Equipment.dumbbell,
    difficulty: Difficulty.intermediate,
    description:
        'Односторонняя тяга для детализации спины. Колено на скамье, лопатка собрана, тяните локтем вдоль корпуса.',
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
  ),
  Exercise(
    id: 'ex_${1008}',
    title: 'Становая тяга',
    muscle: MuscleGroup.back,
    equipment: Equipment.barbell,
    difficulty: Difficulty.intermediate,
    description:
        'Базовое многосуставное движение. Нейтральная спина, толкайте пол ногами, фиксируйте корпус в верхней точке.',
    createdAt: DateTime.now().subtract(const Duration(days: 7)),
  ),
  Exercise(
    id: 'ex_${1009}',
    title: 'Гиперэкстензия',
    muscle: MuscleGroup.back,
    equipment: Equipment.machine,
    difficulty: Difficulty.beginner,
    description:
        'Работа на разгибатели спины и ягодицы. Держите шейный отдел нейтрально, поднимайтесь до ровной линии корпуса.',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
  Exercise(
    id: 'ex_${1010}',
    title: 'Приседание со штангой',
    muscle: MuscleGroup.legs,
    equipment: Equipment.barbell,
    difficulty: Difficulty.advanced,
    description:
        'Опорное упражнение на ноги и корпус. Центр тяжести на середине стопы, колени следуют за носками, сохраняйте нейтральную спину.',
    createdAt: DateTime.now().subtract(const Duration(days: 12)),
  ),
  Exercise(
    id: 'ex_${1011}',
    title: 'Выпады вперёд со штангой',
    muscle: MuscleGroup.legs,
    equipment: Equipment.barbell,
    difficulty: Difficulty.advanced,
    description:
        'Длинный шаг вперёд, корпус слегка наклонён, толкайте пол пяткой передней ноги, удерживайте баланс.',
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Exercise(
    id: 'ex_${1012}',
    title: 'Жим ногами в тренажёре',
    muscle: MuscleGroup.legs,
    equipment: Equipment.machine,
    difficulty: Difficulty.beginner,
    description:
        'Контролируемый вариант приседаний. Держите поясницу прижатой, не выпрямляйте колени до конца, работайте в полном контроле.',
    createdAt: DateTime.now().subtract(const Duration(days: 9)),
  ),
  Exercise(
    id: 'ex_${1013}',
    title: 'Ягодичный мост',
    muscle: MuscleGroup.core,
    equipment: Equipment.bodyweight,
    difficulty: Difficulty.beginner,
    description:
        'Укрепляет ягодицы и заднюю цепь. Прижмите стопы к полу, поднимайте таз до прямой линии корпуса, не прогибая поясницу.',
    createdAt: DateTime.now().subtract(const Duration(days: 14)),
  ),
  Exercise(
    id: 'ex_${1014}',
    title: 'Планка на предплечьях',
    muscle: MuscleGroup.core,
    equipment: Equipment.bodyweight,
    difficulty: Difficulty.intermediate,
    description:
        'Антидвигательное упражнение на корпус. Напрягите пресс и ягодицы, удерживайте нейтральную линию без провалов в пояснице.',
    createdAt: DateTime.now().subtract(const Duration(days: 13)),
  ),
  Exercise(
    id: 'ex_${1015}',
    title: 'Подтягивания широким хватом',
    muscle: MuscleGroup.back,
    equipment: Equipment.bodyweight,
    difficulty: Difficulty.advanced,
    description:
        'Вертикальная тяга с собственным весом. Локти смотрят вниз, грудь тянется к перекладине, избегайте рывков.',
    createdAt: DateTime.now().subtract(const Duration(days: 15)),
  ),
  Exercise(
    id: 'ex_${1016}',
    title: 'Армейский жим',
    muscle: MuscleGroup.shoulders,
    equipment: Equipment.barbell,
    difficulty: Difficulty.intermediate,
    description:
        'Жим штанги стоя. Корпус жёсткий, пресс напряжён, гриф движется по прямой траектории над серединой стопы.',
    createdAt: DateTime.now().subtract(const Duration(days: 6)),
  ),
  Exercise(
    id: 'ex_${1017}',
    title: 'Подъём гантелей через стороны',
    muscle: MuscleGroup.shoulders,
    equipment: Equipment.dumbbell,
    difficulty: Difficulty.beginner,
    description:
        'Изоляция средних дельт. Нейтральные плечи, поднимайте до уровня плеч без раскачки и бросков.',
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
  ),
  Exercise(
    id: 'ex_${1018}',
    title: 'Сгибание рук с гантелями',
    muscle: MuscleGroup.arms,
    equipment: Equipment.dumbbell,
    difficulty: Difficulty.beginner,
    description:
        'Классика на бицепс. Локти остаются под корпусом, движение в контроле, без компенсации спиной.',
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
  ),
  Exercise(
    id: 'ex_${1019}',
    title: 'Французский жим лёжа',
    muscle: MuscleGroup.arms,
    equipment: Equipment.barbell,
    difficulty: Difficulty.intermediate,
    description:
        'Трицепс изолирован. Плечи фиксированы, сгибание и разгибание только в локтях, контролируйте путь грифа.',
    createdAt: DateTime.now().subtract(const Duration(days: 4)),
  ),
  Exercise(
    id: 'ex_${1020}',
    title: 'Берпи',
    muscle: MuscleGroup.fullBody,
    equipment: Equipment.bodyweight,
    difficulty: Difficulty.advanced,
    description:
        'Функциональное упражнение на всё тело. Присед, отжимание и прыжок в одном цикле — работайте в своём темпе.',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
];
