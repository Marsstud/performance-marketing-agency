import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../models/chat_message.dart';
import '../../../models/user_profile.dart';
import '../../../providers/chat_provider.dart';
import '../../../services/hive_boxes.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  bool _isTyping = false;
  String _typingText = 'Lun печатает';
  Timer? _typingTimer;

  @override
  void initState() {
    super.initState();
    ref.listenManual(chatProviderProvider, (previous, next) {
      if (next.hasValue && next.value!.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scrollController.hasClients) {
            _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });
      }
      // Управление индикатором печати
      final isLoading = next.isLoading;
      final hasMessages = next.value?.isNotEmpty ?? false;
      if (isLoading && hasMessages) {
        if (!_isTyping) {
          setState(() => _isTyping = true);
          _startTypingAnimation();
        }
      } else {
        if (_isTyping) {
          setState(() => _isTyping = false);
          _stopTypingAnimation();
        }
      }
    });
  }

  void _startTypingAnimation() {
    int dotCount = 0;
    _typingTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (!mounted) return;
      dotCount = (dotCount + 1) % 4;
      setState(() => _typingText = 'Lun печатает' + '.' * dotCount);
    });
  }

  void _stopTypingAnimation() {
    _typingTimer?.cancel();
    _typingTimer = null;
    setState(() => _typingText = 'Lun печатает');
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _typingTimer?.cancel();
    super.dispose();
  }

  Widget _getAvatarImage() {
    final profileBox = Hive.box<UserProfile>(HiveBoxes.userProfile);
    final profile = profileBox.get('profile');
    final avatarType = profile?.avatar ?? 'cat';
    return Image.asset(
      'assets/$avatarType.png',
      width: 40,
      height: 40,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Icon(
          avatarType == 'cat' ? Icons.pets : Icons.cruelty_free,
          size: 40,
          color: Colors.grey,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatProviderProvider);
    final messages = [...?chatState.value]
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: Column(
        children: [
          if (chatState.isLoading && messages.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final alignment = message.isUser
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start;
                final bubbleColor = message.isUser
                    ? Theme.of(context).colorScheme.primary.withOpacity(0.2)
                    : Theme.of(context).colorScheme.surfaceVariant;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: message.isUser
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start,
                  children: [
                    if (!message.isUser) ...[
                      Padding(
                        padding: const EdgeInsets.only(right: 8, top: 4),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: _getAvatarImage(),
                        ),
                      ),
                    ],
                    Flexible(
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: bubbleColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(message.content),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 4,
                      decoration: const InputDecoration(
                          hintText: 'Спросить или поделиться...'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () async {
                      final text = _controller.text.trim();
                      if (text.isEmpty) return;
                      _controller.clear();
                      await ref
                          .read(chatProviderProvider.notifier)
                          .sendMessage(text);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
