import 'dart:async';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/mood_entry.dart';
import '../services/hive_boxes.dart';

part 'mood_provider.g.dart';

@riverpod
class MoodProvider extends _$MoodProvider {
  late Box<MoodEntry> _box;

  @override
  FutureOr<List<MoodEntry>> build() async {
    _box = Hive.box<MoodEntry>(HiveBoxes.mood);
    return _box.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> addMood(
      {required String emoji, String? summary, String? note}) async {
    final entry = MoodEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      emoji: emoji,
      summary: summary,
      note: note,
      createdAt: DateTime.now(),
    );
    await _box.put(entry.id, entry);
    state = AsyncData([entry, ...?state.value]);
  }
}
