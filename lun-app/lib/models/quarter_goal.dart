import 'package:hive_flutter/hive_flutter.dart';

import 'weekly_task.dart';

part 'quarter_goal.g.dart';

@HiveType(typeId: 3)
class QuarterGoal {
  QuarterGoal({
    required this.id,
    required this.title,
    this.tasks = const [],
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final List<WeeklyTask> tasks;

  QuarterGoal copyWith({String? title, List<WeeklyTask>? tasks}) => QuarterGoal(
        id: id,
        title: title ?? this.title,
        tasks: tasks ?? this.tasks,
      );
}
