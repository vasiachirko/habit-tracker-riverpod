import 'package:hive/hive.dart';

part 'habit.g.dart';

@HiveType(typeId: 0)
class Habit extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  int streak;

  @HiveField(3)
  int bestStreak;

  @HiveField(4)
  DateTime createdAt;

  Habit({
    required this.id,
    required this.title,
    this.streak = 0,
    this.bestStreak = 0,
    required this.createdAt,
  });
}