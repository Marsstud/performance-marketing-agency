import 'dart:async';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/goal.dart';
import '../models/quarter_goal.dart';
import '../models/weekly_task.dart';
import '../services/hive_boxes.dart';

part 'goals_provider.g.dart';

@riverpod
class GoalsProvider extends _$GoalsProvider {
  late Box<Goal> _box;

  @override
  FutureOr<List<Goal>> build() async {
    _box = Hive.box<Goal>(HiveBoxes.goals);
    return _box.values.toList();
  }

  Future<void> addGoal(String title) async {
    final current = List<Goal>.from(state.value ?? const <Goal>[]);
    final goal = Goal(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      quarters: const [],
    );
    await _box.put(goal.id, goal);
    state = AsyncData([...current, goal]);
  }

  Future<void> addQuarter(String goalId, String title) async {
    final goals = List<Goal>.from(state.value ?? const <Goal>[]);
    final index = goals.indexWhere((g) => g.id == goalId);
    if (index == -1) return;
    final updatedGoal = goals[index];
    final newQuarter = QuarterGoal(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      tasks: const [],
    );
    final updated = updatedGoal.copyWith(
      quarters: [...updatedGoal.quarters, newQuarter],
    );
    goals[index] = updated;
    await _box.put(updated.id, updated);
    state = AsyncData(List<Goal>.from(goals));
  }

  Future<void> toggleTask(
      String goalId, String quarterId, String taskId) async {
    final goals = List<Goal>.from(state.value ?? const <Goal>[]);
    final goalIndex = goals.indexWhere((g) => g.id == goalId);
    if (goalIndex == -1) return;
    final quarterIndex =
        goals[goalIndex].quarters.indexWhere((q) => q.id == quarterId);
    if (quarterIndex == -1) return;

    final quarter = goals[goalIndex].quarters[quarterIndex];
    final taskIndex = quarter.tasks.indexWhere((t) => t.id == taskId);
    if (taskIndex == -1) return;

    final updatedTasks = [...quarter.tasks];
    final toggled = updatedTasks[taskIndex]
        .copyWith(isDone: !updatedTasks[taskIndex].isDone);
    updatedTasks[taskIndex] = toggled;

    final updatedQuarter = quarter.copyWith(tasks: updatedTasks);
    final updatedGoal = goals[goalIndex].copyWith(
      quarters: goals[goalIndex]
          .quarters
          .map((q) => q.id == quarterId ? updatedQuarter : q)
          .toList(),
    );
    goals[goalIndex] = updatedGoal;
    await _box.put(updatedGoal.id, updatedGoal);
    state = AsyncData(List<Goal>.from(goals));
  }

  Future<void> addWeeklyTask(
      String goalId, String quarterId, String title) async {
    final goals = List<Goal>.from(state.value ?? const <Goal>[]);
    final goalIndex = goals.indexWhere((g) => g.id == goalId);
    if (goalIndex == -1) return;
    final quarterIndex =
        goals[goalIndex].quarters.indexWhere((q) => q.id == quarterId);
    if (quarterIndex == -1) return;

    final newTask = WeeklyTask(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
    );
    final quarter = goals[goalIndex].quarters[quarterIndex];
    final updatedQuarter = quarter.copyWith(tasks: [...quarter.tasks, newTask]);
    final updatedGoal = goals[goalIndex].copyWith(
      quarters: goals[goalIndex]
          .quarters
          .map((q) => q.id == quarterId ? updatedQuarter : q)
          .toList(),
    );
    goals[goalIndex] = updatedGoal;
    await _box.put(updatedGoal.id, updatedGoal);
    state = AsyncData(List<Goal>.from(goals));
  }
}
