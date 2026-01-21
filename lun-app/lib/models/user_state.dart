import 'package:hive_flutter/hive_flutter.dart';

part 'user_state.g.dart';

@HiveType(typeId: 8)
class UserState {
  UserState({
    required this.currentMood,
    required this.lifeStage,
    required this.lastAnalyzedMessage,
    required this.lastUpdated,
  });

  @HiveField(0)
  final String currentMood; // 'positive', 'neutral', 'sad', 'crisis'

  @HiveField(1)
  final String lifeStage; // 'young', 'adult', 'senior'

  @HiveField(2)
  final String lastAnalyzedMessage;

  @HiveField(3)
  final DateTime lastUpdated;
}
