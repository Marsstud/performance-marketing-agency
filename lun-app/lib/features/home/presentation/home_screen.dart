import 'package:flutter/material.dart';

import '../../chat/presentation/chat_screen.dart';
import '../../goals/presentation/goals_screen.dart';
import '../../mood/presentation/mood_screen.dart';
import '../../quotes/presentation/quotes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final _tabs = const [
    ChatScreen(),
    MoodScreen(),
    GoalsScreen(),
    QuotesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (value) => setState(() => _index = value),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(
              icon: Icon(Icons.emoji_emotions_outlined), label: 'Mood'),
          BottomNavigationBarItem(
              icon: Icon(Icons.flag_outlined), label: 'Goals'),
          BottomNavigationBarItem(
              icon: Icon(Icons.format_quote), label: 'Quotes'),
        ],
      ),
    );
  }
}
