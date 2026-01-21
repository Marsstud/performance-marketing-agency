import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/mood_entry.dart';
import '../../providers/mood_provider.dart';
import '../../services/hive_boxes.dart';
import 'package:hive_flutter/hive_flutter.dart';

class MoodCheckinScreen extends ConsumerStatefulWidget {
  const MoodCheckinScreen({super.key});

  @override
  ConsumerState<MoodCheckinScreen> createState() => _MoodCheckinScreenState();
}

class _MoodCheckinScreenState extends ConsumerState<MoodCheckinScreen> {
  final _noteController = TextEditingController();
  String? _selectedMood;

  final _moods = const [
    {'icon': Icons.sentiment_very_dissatisfied, 'label': 'Очень плохо'},
    {'icon': Icons.sentiment_dissatisfied, 'label': 'Плохо'},
    {'icon': Icons.sentiment_neutral, 'label': 'Нормально'},
    {'icon': Icons.sentiment_satisfied, 'label': 'Хорошо'},
    {'icon': Icons.sentiment_very_satisfied, 'label': 'Отлично'},
    {'icon': Icons.sentiment_very_satisfied, 'label': 'Великолепно'},
  ];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood Check-in')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Как ты себя чувствуешь?',
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: _moods.length,
              itemBuilder: (context, index) {
                final mood = _moods[index];
                final isSelected = _selectedMood == mood['label'];
                return GestureDetector(
                  onTap: () =>
                      setState(() => _selectedMood = mood['label'] as String?),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(mood['icon'] as IconData, size: 32),
                        const SizedBox(height: 8),
                        Text(mood['label'] as String,
                            textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Расскажи подробнее...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Сохранить'),
              onPressed: _selectedMood == null
                  ? null
                  : () async {
                      final box = Hive.box<MoodEntry>(HiveBoxes.mood);
                      final entry = MoodEntry(
                        id: DateTime.now().microsecondsSinceEpoch.toString(),
                        emoji: _selectedMood!,
                        summary: _noteController.text.isNotEmpty
                            ? _noteController.text
                            : null,
                        note: null,
                        createdAt: DateTime.now(),
                      );
                      await box.put(entry.id, entry);
                      ref.invalidate(
                          moodProviderProvider); // Обновить провайдер
                      _noteController.clear();
                      setState(() => _selectedMood = null);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Настроение сохранено!')),
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }
}
