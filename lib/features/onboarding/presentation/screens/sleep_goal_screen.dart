import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sleep_tracker/features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:sleep_tracker/features/onboarding/presentation/widgets/onboarding_progress_bar.dart';
import 'package:sleep_tracker/routing/routes.dart';

/// Onboarding step 2 — Sleep Goal.
///
/// Lets the user choose their nightly sleep target using a labelled slider.
/// Bedtime is auto-computed from the goal and a default 7:30 AM wake time.
class SleepGoalScreen extends ConsumerWidget {
  const SleepGoalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingControllerProvider);
    final notifier = ref.read(onboardingControllerProvider.notifier);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // ── App bar ──────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Back button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_rounded),
                      iconSize: 24,
                      tooltip: 'Back',
                      style: IconButton.styleFrom(
                        foregroundColor: colorScheme.onSurface,
                      ),
                      onPressed: () => context.go(Routes.onboardingWelcome),
                    ),
                  ),
                  // Centred title
                  Text(
                    'Sleep Goal',
                    style: textTheme.titleMedium?.copyWith(
                      fontFamily: 'Raleway',
                      fontWeight: FontWeight.w700,
                      fontVariations: const <FontVariation>[FontVariation('wght', 700)],
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),

            // ── Scrollable body ──────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 16),

                    // Progress bar
                    const OnboardingProgressBar(currentStep: 2, totalSteps: 3),

                    const SizedBox(height: 28),

                    // Heading
                    Text(
                      'How much sleep do you need?',
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall?.copyWith(
                        fontFamily: 'Lora',
                        fontWeight: FontWeight.w700,
                        fontVariations: const <FontVariation>[FontVariation('wght', 700)],
                        color: colorScheme.onSurface,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Subtitle
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 280),
                      child: Text(
                        'Setting a consistent goal helps improve your energy levels.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          fontFamily: 'Raleway',
                          color: colorScheme.onSurface.withAlpha(140),
                          height: 1.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // ── Goal card ────────────────────────────────────────
                    _GoalCard(state: state, notifier: notifier),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            // ── Buttons ──────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
              child: Column(
                children: [
                  // Continue
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () =>
                          context.go(Routes.onboardingPermissions),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        elevation: isDark ? 4 : 0,
                        shadowColor: isDark
                            ? colorScheme.primary.withAlpha(100)
                            : Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(
                          fontFamily: 'Raleway',
                          fontWeight: FontWeight.w600,
                          fontVariations: <FontVariation>[FontVariation('wght', 600)],
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Skip
                  TextButton(
                    onPressed: () => context.go(Routes.onboardingPermissions),
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurface.withAlpha(120),
                    ),
                    child: const Text(
                      "I'll do this later",
                      style: TextStyle(
                        fontFamily: 'Raleway',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Goal Card
// ─────────────────────────────────────────────────────────────────────────────

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.state, required this.notifier});

  final OnboardingState state;
  final OnboardingController notifier;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      decoration: BoxDecoration(
        color: isDark
            ? colorScheme.surfaceContainer
            : colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.primary.withAlpha(18),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withAlpha(26),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Goal display
          Text(
            state.sleepGoalFormatted,
            style: TextStyle(
              fontFamily: 'Lora',
              fontWeight: FontWeight.w700,
              fontVariations: const <FontVariation>[FontVariation('wght', 700)],
              fontSize: 48,
              color: colorScheme.primary,
              height: 1,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            'Recommended for your age',
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurface.withAlpha(120),
              fontStyle: FontStyle.italic,
            ),
          ),

          const SizedBox(height: 24),

          // Slider
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: colorScheme.primary,
              inactiveTrackColor: colorScheme.primary.withAlpha(38),
              thumbColor: colorScheme.primary,
              overlayColor: colorScheme.primary.withAlpha(26),
              thumbShape:
                  const RoundSliderThumbShape(enabledThumbRadius: 12),
              trackHeight: 5,
            ),
            child: Slider(
              min: 6.0,
              max: 10.0,
              divisions: 8, // 0.5-hour steps
              value: state.sleepGoalHours,
              onChanged: notifier.setSleepGoalHours,
            ),
          ),

          // Tick labels
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _kSliderLabels
                  .map(
                    (label) => Text(
                      label,
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurface.withAlpha(120),
                        fontSize: 11,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),

          const SizedBox(height: 20),

          // Wake-up / Bedtime tiles
          Row(
            children: [
              Expanded(
                child: _InfoTile(
                  icon: Icons.wb_twilight_rounded,
                  label: 'Wake Up',
                  value: state.wakeTimeFormatted,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoTile(
                  icon: Icons.bedtime_rounded,
                  label: 'Bedtime',
                  value: state.bedTimeFormatted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

const _kSliderLabels = ['6h', '7h', '8h', '9h', '10h'];

// ─────────────────────────────────────────────────────────────────────────────
// Info Tile
// ─────────────────────────────────────────────────────────────────────────────

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colorScheme.primary.withAlpha(18),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: colorScheme.primary),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurface.withAlpha(153),
                    fontSize: 10,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value,
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontVariations: const <FontVariation>[FontVariation('wght', 600)],
                    color: colorScheme.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
