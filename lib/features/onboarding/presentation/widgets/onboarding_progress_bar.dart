import 'package:flutter/material.dart';

/// Horizontal step-progress bar used on the Sleep-Goal and Notifications
/// onboarding screens.
///
/// Displays "Step [currentStep] of [totalSteps]" alongside a pill-shaped fill
/// bar that reflects the percentage complete.
class OnboardingProgressBar extends StatelessWidget {
  const OnboardingProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  }) : assert(currentStep >= 1 && currentStep <= totalSteps);

  final int currentStep;
  final int totalSteps;

  double get _progress => currentStep / totalSteps;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'STEP $currentStep OF $totalSteps',
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurface.withAlpha(140),
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
                fontVariations: const <FontVariation>[FontVariation('wght', 600)],
              ),
            ),
            Text(
              '${(_progress * 100).round()}%',
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
                fontVariations: const <FontVariation>[FontVariation('wght', 700)],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: Stack(
                children: [
                  // Track
                  Container(
                    height: 6,
                    width: constraints.maxWidth,
                    color: colorScheme.primary.withAlpha(26), // /10 opacity
                  ),
                  // Fill
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                    height: 6,
                    width: constraints.maxWidth * _progress,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
