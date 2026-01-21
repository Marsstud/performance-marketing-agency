import 'dart:async';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/daily_entry.dart';
import '../services/hive_boxes.dart';

part 'daily_checkin_provider.g.dart';

@riverpod
class DailyCheckinProvider extends _$DailyCheckinProvider {
  late Box<DailyEntry> _box;

  @override
  FutureOr<List<DailyEntry>> build() async {
    _box = Hive.box<DailyEntry>(HiveBoxes.dailyEntries);
    return _box.values.toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> addDailyEntry({
    required String moodEmoji,
    required String note,
  }) async {
    final entry = DailyEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      moodEmoji: moodEmoji,
      note: note,
      date: DateTime.now(),
    );
    await _box.put(entry.id, entry);
    state = AsyncData([entry, ...?state.value]);
  }

  bool hasCheckedInToday() {
    final today = DateTime.now();
    final todayEntries = _box.values.where((entry) =>
        entry.date.year == today.year &&
        entry.date.month == today.month &&
        entry.date.day == today.day);
    return todayEntries.isNotEmpty;
  }
}
