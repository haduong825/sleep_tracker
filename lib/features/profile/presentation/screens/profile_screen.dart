import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen showing user profile and sleep goal settings
/// TODO: Implement profile editing, sleep goals configuration, settings
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Icon(Icons.person, size: 48, color: Theme.of(context).colorScheme.onPrimary),
            ),
            const SizedBox(height: 24),
            Text(
              'Your Profile',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            const Text(
              'Profile settings and sleep goals\nconfiguration coming soon!',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
