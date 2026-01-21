import 'package:hive_flutter/hive_flutter.dart';

import 'quarter_goal.dart';

part 'goal.g.dart';

@HiveType(typeId: 2)
class Goal {
  Goal({
    required this.id,
    required this.title,
    this.quarters = const [],
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final List<QuarterGoal> quarters;

  Goal copyWith({String? title, List<QuarterGoal>? quarters}) => Goal(
        id: id,
        title: title ?? this.title,
        quarters: quarters ?? this.quarters,
      );
}
