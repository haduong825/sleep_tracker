import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Screen for creating or editing a sleep log entry
/// TODO: Implement full form with bed time, wake time, quality rating, notes
class SleepLogEntryScreen extends ConsumerWidget {
  final String? sleepLogId; // null = create, non-null = edit

  const SleepLogEntryScreen({super.key, this.sleepLogId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isEditing = sleepLogId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Sleep Log' : 'Log Sleep'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bedtime, size: 80, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 24),
            Text(
              isEditing ? 'Edit Sleep Log' : 'New Sleep Entry',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            const Text(
              'Sleep log form coming soon!\nTrack your bed time, wake time, and quality.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            OutlinedButton(
              onPressed: () => context.pop(),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
