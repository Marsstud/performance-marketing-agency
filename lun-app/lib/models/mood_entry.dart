import 'package:hive_flutter/hive_flutter.dart';

part 'mood_entry.g.dart';

@HiveType(typeId: 1)
class MoodEntry {
  MoodEntry({
    required this.id,
    required this.emoji,
    this.summary,
    this.note,
    required this.createdAt,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String emoji;

  @HiveField(2)
  final String? summary;

  @HiveField(3)
  final String? note;

  @HiveField(4)
  final DateTime createdAt;
}
