import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../models/habit.dart';

final uuid = Uuid();

// Этот провайдер будет хранить весь список привычек
final habitsProvider = StateNotifierProvider<HabitsNotifier, List<Habit>>((ref) {
  return HabitsNotifier();
});

class HabitsNotifier extends StateNotifier<List<Habit>> {
  HabitsNotifier() : super([]) {
    _loadHabits();
  }

  final _box = Hive.box<Habit>('habits');

  // Загружаем все привычки из Hive при старте
  Future<void> _loadHabits() async {
    state = _box.values.toList();
  }

  // Добавляем новую привычку
  void add(String title) {
    final newHabit = Habit(
      id: uuid.v4(),
      title: title.trim(),
      createdAt: DateTime.now(),
    );
    _box.add(newHabit);
    state = [...state, newHabit]; // обновляем UI
  }

  // Увеличиваем стрик
  void incrementStreak(String id) {
    final index = state.indexWhere((h) => h.id == id);
    if (index == -1) return;

    final habit = state[index];
    final updated = Habit(
      id: habit.id,
      title: habit.title,
      streak: habit.streak + 1,
      bestStreak: (habit.streak + 1) > habit.bestStreak ? habit.streak + 1 : habit.bestStreak,
      createdAt: habit.createdAt,
    );

    _box.putAt(_box.values.toList().indexOf(habit), updated);
    state = state.map((h) => h.id == id ? updated : h).toList();
  }

  // Удаляем привычку
  void delete(String id) {
    final habit = state.firstWhere((h) => h.id == id);
    habit.delete(); // Hive удалит
    state = state.where((h) => h.id != id).toList();
  }
}