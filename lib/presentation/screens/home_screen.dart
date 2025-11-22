import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/habits/habits_notifier.dart';
import 'add_habit_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Смотрим на провайдер — как только state изменится, экран перерисуется сам
    final habits = ref.watch(habitsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои привычки'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: habits.isEmpty
          ? const Center(
              child: Text(
                'Пока нет привычек\nНажми + чтобы добавить',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: habits.length,
              itemBuilder: (context, index) {
                final habit = habits[index];
                return Dismissible(
                  key: ValueKey(habit.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child:
                        const Icon(Icons.delete, color: Colors.white, size: 32),
                  ),
                  onDismissed: (_) =>
                      ref.read(habitsProvider.notifier).delete(habit.id),
                  child: Card(
                    child: ListTile(
                      leading: const Icon(Icons.track_changes,
                          color: Colors.deepPurple),
                      title: Text(habit.title,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(
                        'Текущий стрик: ${habit.streak} дн. • Лучший: ${habit.bestStreak}',
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: Colors.green,
                        child: IconButton(
                          icon: const Icon(Icons.add, color: Colors.white),
                          onPressed: () => ref
                              .read(habitsProvider.notifier)
                              .incrementStreak(habit.id),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddHabitScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
