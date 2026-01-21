import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../models/user_auth.dart';
import '../../../models/user_profile.dart';
import '../../../services/hive_boxes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    scheduleMicrotask(() async {
      await Future<void>.delayed(const Duration(milliseconds: 900));
      if (mounted) {
        final authBox = Hive.box<UserAuth>(HiveBoxes.userAuth);
        final auth = authBox.get('auth');
        if (auth == null || !auth.isVerified) {
          context.go('/auth');
        } else {
          final profileBox = Hive.box<UserProfile>(HiveBoxes.userProfile);
          final profile = profileBox.get('profile');
          if (profile != null) {
            context.go('/home');
          } else {
            context.go('/profile_setup');
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Lun',
              style: theme.textTheme.displayMedium
                  ?.copyWith(color: theme.colorScheme.primary),
            ),
            const SizedBox(height: 12),
            Text(
              'Тихий друг и наставник',
              style: theme.textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
