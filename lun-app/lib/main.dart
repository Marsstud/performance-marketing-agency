import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'models/chat_message.dart';
import 'models/daily_entry.dart';
import 'models/goal.dart';
import 'models/mood_entry.dart';
import 'models/quarter_goal.dart';
import 'models/user_auth.dart';
import 'models/user_profile.dart';
import 'models/user_state.dart';
import 'models/weekly_task.dart';
import 'services/hive_boxes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(ChatMessageAdapter());
  Hive.registerAdapter(MoodEntryAdapter());
  Hive.registerAdapter(GoalAdapter());
  Hive.registerAdapter(QuarterGoalAdapter());
  Hive.registerAdapter(WeeklyTaskAdapter());
  Hive.registerAdapter(UserAuthAdapter());
  Hive.registerAdapter(UserProfileAdapter());
  Hive.registerAdapter(GenderAdapter());
  Hive.registerAdapter(DailyEntryAdapter());
  Hive.registerAdapter(UserStateAdapter());

  if (!Hive.isBoxOpen(HiveBoxes.chat)) {
    await Hive.openBox<ChatMessage>(HiveBoxes.chat);
  }
  if (!Hive.isBoxOpen(HiveBoxes.mood)) {
    await Hive.openBox<MoodEntry>(HiveBoxes.mood);
  }
  if (!Hive.isBoxOpen(HiveBoxes.goals)) {
    await Hive.openBox<Goal>(HiveBoxes.goals);
  }
  if (!Hive.isBoxOpen(HiveBoxes.userAuth)) {
    await Hive.openBox<UserAuth>(HiveBoxes.userAuth);
  }
  if (!Hive.isBoxOpen(HiveBoxes.authMethod)) {
    await Hive.openBox<String>(HiveBoxes.authMethod);
  }
  if (!Hive.isBoxOpen(HiveBoxes.userProfile)) {
    await Hive.openBox<UserProfile>(HiveBoxes.userProfile);
  }
  if (!Hive.isBoxOpen(HiveBoxes.dailyEntries)) {
    await Hive.openBox<DailyEntry>(HiveBoxes.dailyEntries);
  }
  if (!Hive.isBoxOpen(HiveBoxes.userState)) {
    await Hive.openBox<UserState>(HiveBoxes.userState);
  }

  runApp(const ProviderScope(child: LunApp()));
}
