import 'package:hive_flutter/hive_flutter.dart';

part 'weekly_task.g.dart';

@HiveType(typeId: 4)
class WeeklyTask {
  WeeklyTask({
    required this.id,
    required this.title,
    this.isDone = false,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final bool isDone;

  WeeklyTask copyWith({bool? isDone, String? title}) => WeeklyTask(
        id: id,
        title: title ?? this.title,
        isDone: isDone ?? this.isDone,
      );
}
