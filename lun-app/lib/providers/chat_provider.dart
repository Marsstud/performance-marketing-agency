import 'dart:async';
import 'dart:math';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/chat_message.dart';
import '../models/daily_entry.dart';
import '../models/user_profile.dart';
import '../services/hive_boxes.dart';
import '../services/llm_client.dart';
import '../services/quotes_service.dart';

part 'chat_provider.g.dart';

@riverpod
class ChatProvider extends _$ChatProvider {
  late Box<ChatMessage> _box;
  late Box<UserProfile> _profileBox;
  late Box<DailyEntry> _dailyBox;
  final _llm =
      LlmClient(geminiApiKey: 'AIzaSyBH63ZJLDY2LyinwUg1pNgmRMLN_no8U6U');

  @override
  FutureOr<List<ChatMessage>> build() async {
    _box = Hive.box<ChatMessage>(HiveBoxes.chat);
    _profileBox = Hive.box<UserProfile>(HiveBoxes.userProfile);
    _dailyBox = Hive.box<DailyEntry>(HiveBoxes.dailyEntries);
    final items = _box.values.toList();
    items.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return items;
  }

  Future<void> sendMessage(String content) async {
    final userMessage = ChatMessage(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      content: content,
      isUser: true,
      timestamp: DateTime.now(),
    );
    await _box.put(userMessage.id, userMessage);
    final current = [...(state.value ?? <ChatMessage>[])];
    final updated = [...current, userMessage];
    final limited =
        updated.length > 200 ? updated.sublist(updated.length - 200) : updated;
    state = AsyncData(limited);

    // Call LLM (default: local Ollama). Adjust LlmClient if needed.
    final replyText = await _llm.generateReply(content);
    final assistantMessage = ChatMessage(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      content: replyText,
      isUser: false,
      timestamp: DateTime.now(),
    );
    await _box.put(assistantMessage.id, assistantMessage);
    final finalUpdated = [...current, userMessage, assistantMessage];
    final finalLimited = finalUpdated.length > 200
        ? finalUpdated.sublist(finalUpdated.length - 200)
        : finalUpdated;
    state = AsyncData(finalLimited);

    // Check for profile data collection
    await _checkProfileCompletion();

    // Check for daily check-in
    await _checkDailyCheckin();

    // Suggest a personalized quote
    await _suggestQuote(content);
  }

  Future<void> _checkProfileCompletion() async {
    final profile = _profileBox.get('profile');
    if (profile == null || profile.goals.isEmpty) {
      final question = ChatMessage(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        content: 'Расскажи о себе? Какие у тебя основные цели?',
        isUser: false,
        timestamp: DateTime.now(),
      );
      await _box.put(question.id, question);
      final updated = [...?state.value, question];
      state = AsyncData(updated);
    }
  }

  Future<void> _checkDailyCheckin() async {
    final today = DateTime.now();
    final todayEntries = _dailyBox.values.where((entry) =>
        entry.date.year == today.year &&
        entry.date.month == today.month &&
        entry.date.day == today.day);
    if (todayEntries.isEmpty) {
      final question = ChatMessage(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        content: 'Как твое настроение сегодня? Что ты хочешь достичь?',
        isUser: false,
        timestamp: DateTime.now(),
      );
      await _box.put(question.id, question);
      final updated = [...?state.value, question];
      state = AsyncData(updated);
    }
  }

  Future<void> _suggestQuote(String userMessage) async {
    if (Random().nextDouble() < 0.3) {
      // 30% chance
      final profile = _profileBox.get('profile');
      final quote = QuotesService().getPersonalizedQuote(userMessage, profile);
      if (quote != null) {
        final quoteMessage = ChatMessage(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          content:
              'Вот цитата, которая может помочь: "${quote.text}" — ${quote.author}',
          isUser: false,
          timestamp: DateTime.now(),
        );
        await _box.put(quoteMessage.id, quoteMessage);
        final updated = [...?state.value, quoteMessage];
        state = AsyncData(updated);
      }
    }
  }

  Future<void> clearChat() async {
    await _box.clear();
    state = const AsyncData([]);
  }
}
