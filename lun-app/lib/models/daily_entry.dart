import 'package:hive_flutter/hive_flutter.dart';

part 'daily_entry.g.dart';

@HiveType(typeId: 7)
class DailyEntry {
  DailyEntry({
    required this.id,
    required this.moodEmoji,
    required this.note,
    required this.date,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String moodEmoji;

  @HiveField(2)
  final String note;

  @HiveField(3)
  final DateTime date;
}
