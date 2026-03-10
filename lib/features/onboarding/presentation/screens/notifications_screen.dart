import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sleep_tracker/features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:sleep_tracker/features/onboarding/presentation/widgets/onboarding_progress_bar.dart';
import 'package:sleep_tracker/routing/routes.dart';

/// Onboarding step 3 — Notification permissions.
///
/// Presents the notification value-prop, lets the user choose which
/// categories they'd like, then asks for the OS permission.
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingControllerProvider);
    final notifier = ref.read(onboardingControllerProvider.notifier);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Accent for checked items — green-500 / green-400.
    final successColor = isDark
        ? const Color(0xFF4ADE80) // green-400
        : const Color(0xFF22C55E); // green-500

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Column(
        children: [
          // ── Gradient header ──────────────────────────────────────────
          _GradientHeader(
            primaryColor: colorScheme.primary,
            isDark: isDark,
            onBack: () => context.go(Routes.onboardingGoals),
          ),

          // ── Scrollable content ───────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 28),

                  // Step progress
                  const OnboardingProgressBar(currentStep: 3, totalSteps: 3),

                  const SizedBox(height: 28),

                  // Title
                  Text(
                    'Never miss a peak',
                    style: textTheme.headlineSmall?.copyWith(
                      fontFamily: 'Raleway',
                      fontWeight: FontWeight.w700,
                      fontVariations: const <FontVariation>[FontVariation('wght', 700)],
                      color: colorScheme.onSurface,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Subtitle
                  Text(
                    'Enable notifications to stay in sync with your '
                    'circadian rhythm and maximise your energy throughout '
                    'the day.',
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface.withAlpha(153),
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Benefit items
                  _BenefitItem(
                    icon: Icons.nights_stay_rounded,
                    title: 'Bedtime reminders',
                    description: 'Gentle nudges to wind down at the right time.',
                    checked: state.bedtimeReminders,
                    successColor: successColor,
                    onChanged: (v) =>
                        notifier.toggleBedtimeReminders(enabled: v),
                  ),
                  const SizedBox(height: 12),
                  _BenefitItem(
                    icon: Icons.alarm_rounded,
                    title: 'Wake-up alerts',
                    description: 'Rise at the ideal moment in your sleep cycle.',
                    checked: state.wakeUpAlerts,
                    successColor: successColor,
                    onChanged: (v) => notifier.toggleWakeUpAlerts(enabled: v),
                  ),
                  const SizedBox(height: 12),
                  _BenefitItem(
                    icon: Icons.bolt_rounded,
                    title: 'Energy peak alerts',
                    description: 'Get notified when your energy is at its highest.',
                    checked: state.energyPeakAlerts,
                    successColor: successColor,
                    onChanged: (v) =>
                        notifier.toggleEnergyPeakAlerts(enabled: v),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // ── Buttons ──────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  // Enable Notifications
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO(Phase 2): call permission_handler to request
                        // notification permission here before navigating.
                        context.go(Routes.login);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        elevation: 2,
                        shadowColor: colorScheme.primary.withAlpha(77),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Enable Notifications',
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

                  // Not Now
                  TextButton(
                    onPressed: () => context.go(Routes.login),
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurface.withAlpha(120),
                    ),
                    child: const Text(
                      'Not Now',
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
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Gradient Header
// ─────────────────────────────────────────────────────────────────────────────

class _GradientHeader extends StatelessWidget {
  const _GradientHeader({
    required this.primaryColor,
    required this.isDark,
    required this.onBack,
  });

  final Color primaryColor;
  final bool isDark;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Stack(
        children: [
          // Gradient background
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    primaryColor.withAlpha(26), // ~10 %
                    primaryColor.withAlpha(77), // ~30 %
                  ],
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.notifications_active_rounded,
                  size: 88,
                  color: primaryColor,
                ),
              ),
            ),
          ),

          // Back button — frosted glass effect
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Material(
                  color: (isDark
                          ? const Color(0xFF1E293B) // slate-800
                          : Colors.white)
                      .withAlpha(204), // ~80 %
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: onBack,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.arrow_back_rounded,
                        size: 22,
                        color: isDark
                            ? const Color(0xFFE2E8F0) // slate-200
                            : const Color(0xFF1E293B), // slate-800
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Benefit Item
// ─────────────────────────────────────────────────────────────────────────────

class _BenefitItem extends StatelessWidget {
  const _BenefitItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.checked,
    required this.successColor,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool checked;
  final Color successColor;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () => onChanged(!checked),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: checked
              ? successColor.withAlpha(18)
              : colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: checked
                ? successColor.withAlpha(100)
                : colorScheme.outline.withAlpha(60),
          ),
        ),
        child: Row(
          children: [
            // Check circle
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: checked ? successColor : Colors.transparent,
                border: Border.all(
                  color: checked
                      ? successColor
                      : colorScheme.outline.withAlpha(120),
                  width: 2,
                ),
              ),
              child: checked
                  ? const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),

            const SizedBox(width: 14),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontVariations: const <FontVariation>[FontVariation('wght', 600)],
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface.withAlpha(140),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Icon
            Icon(
              icon,
              size: 20,
              color: checked
                  ? successColor
                  : colorScheme.onSurface.withAlpha(100),
            ),
          ],
        ),
      ),
    );
  }
}
