import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/mood_provider.dart';

class MoodScreen extends ConsumerStatefulWidget {
  const MoodScreen({super.key});

  @override
  ConsumerState<MoodScreen> createState() => _MoodScreenState();
}

class _MoodScreenState extends ConsumerState<MoodScreen> {
  final _noteController = TextEditingController();
  String? _selectedEmoji;
  final _emojis = const ['😔', '😐', '🙂', '😊', '🤗'];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final moodState = ref.watch(moodProviderProvider);
    final entries = moodState.value ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Mood check-in')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              children: _emojis
                  .map(
                    (emoji) => ChoiceChip(
                      label: Text(emoji, style: const TextStyle(fontSize: 20)),
                      selected: _selectedEmoji == emoji,
                      onSelected: (_) => setState(() => _selectedEmoji = emoji),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration:
                  const InputDecoration(hintText: 'Как ты себя чувствуешь?'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.save_outlined),
              label: const Text('Сохранить'),
              onPressed: _selectedEmoji == null
                  ? null
                  : () async {
                      await ref.read(moodProviderProvider.notifier).addMood(
                            emoji: _selectedEmoji!,
                            summary: _noteController.text.trim().isEmpty
                                ? null
                                : _noteController.text.trim(),
                          );
                      _noteController.clear();
                      setState(() => _selectedEmoji = null);
                    },
            ),
            const SizedBox(height: 24),
            Text('Недавние записи',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  return ListTile(
                    leading:
                        Text(entry.emoji, style: const TextStyle(fontSize: 20)),
                    title: Text(entry.summary ?? 'Без заметки'),
                    subtitle: Text(entry.createdAt.toLocal().toString()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
