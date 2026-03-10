import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sleep_tracker/core/domain/entities/sleep_log.dart';
import 'package:sleep_tracker/core/theme/app_colors.dart';
import 'package:sleep_tracker/core/domain/failures/failures.dart';
import 'package:sleep_tracker/core/domain/usecases/calculate_sleep_debt.dart';
import 'package:sleep_tracker/core/providers/usecase_providers.dart';
import 'package:sleep_tracker/features/auth/providers/auth_providers.dart';
import 'package:sleep_tracker/routing/routes.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    return '${hours}h ${minutes}m';
  }

  Duration _toDuration(double hours) {
    return Duration(
      hours: hours.floor(),
      minutes: ((hours % 1) * 60).round(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final userAsync = ref.watch(currentUserProvider);
    final getRecentSleepLogs = ref.read(getRecentSleepLogsUseCaseProvider);
    final calculateSleepDebt = ref.read(calculateSleepDebtUseCaseProvider);

    return userAsync.when(
      data: (user) {
        if (user == null) {
          return const Scaffold(
            body: Center(child: Text('Please log in')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('Welcome, ${user.name ?? "User"}'),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () => context.go(Routes.settings),
              ),
            ],
          ),
          body: FutureBuilder(
            future: Future.wait([
              getRecentSleepLogs(userId: user.id, days: 7),
              calculateSleepDebt(userId: user.id),
            ]),
            builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return const Center(child: Text('Error loading data'));
          }

          final recentLogsResult =
              snapshot.data![0] as Either<Failure, List<SleepLog>>;
          final sleepDebtResult =
              snapshot.data![1] as Either<Failure, SleepDebtResult>;

          return recentLogsResult.fold(
            (failure) => Center(child: Text('Error: ${failure.message}')),
            (sleepLogs) {
              if (sleepLogs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.bedtime_outlined,
                        size: 80,
                        color: theme.colorScheme.primary.withOpacity(0.5),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No sleep data yet',
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Start logging your sleep to see insights',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () => context.go(Routes.sleepLog),
                        icon: const Icon(Icons.add),
                        label: const Text('Log Sleep'),
                      ),
                    ],
                  ),
                );
              }

              // Calculate statistics
              final totalDuration = sleepLogs.fold<Duration>(
                Duration.zero,
                (sum, log) => sum + _toDuration(log.durationHours),
              );
              final avgDuration = totalDuration ~/ sleepLogs.length;

              final totalQuality = sleepLogs.fold<int>(
                0,
                (sum, log) => sum + log.qualityRating,
              );
              final avgQuality = (totalQuality / sleepLogs.length).round();

              final sleepDebtDuration = sleepDebtResult.fold(
                (failure) => Duration.zero,
                (debt) => _toDuration(debt.totalDebtHours),
              );

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stats Cards
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.nights_stay,
                            title: 'Avg Sleep',
                            value: _formatDuration(avgDuration),
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.star,
                            title: 'Avg Quality',
                            value: '$avgQuality/10',
                            color: theme.colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.trending_up,
                            title: 'Sleep Debt',
                            value: _formatDuration(sleepDebtDuration),
                            color: sleepDebtDuration.inMinutes > 60
                                ? AppColors.warning
                                : AppColors.success,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.calendar_today,
                            title: 'Last 7 Days',
                            value: '${sleepLogs.length} logs',
                            color: theme.colorScheme.tertiary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Recent Sleep Logs
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Sleep Logs',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () => context.go(Routes.sleepHistory),
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Sleep Log List
                    ...sleepLogs.take(5).map((log) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: Icon(
                              Icons.bedtime,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          title: Text(
                            DateFormat('EEEE, MMM d').format(log.bedTime),
                          ),
                          subtitle: Text(
                            '${DateFormat('h:mm a').format(log.bedTime)} - ${DateFormat('h:mm a').format(log.wakeTime)}',
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                log.formattedDuration,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.star, size: 14),
                                  const SizedBox(width: 2),
                                  Text('${log.qualityRating}/10'),
                                ],
                              ),
                            ],
                          ),
                          onTap: () {
                            // Navigate to sleep log detail/edit
                            context.go(Routes.sleepLog);
                          },
                        ),
                      );
                    }),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go(Routes.sleepLog),
        icon: const Icon(Icons.add),
        label: const Text('Log Sleep'),
      ),
    );
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        body: Center(child: Text('Error: $error')),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
