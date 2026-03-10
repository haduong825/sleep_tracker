import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sleep_tracker/features/onboarding/presentation/widgets/onboarding_page_indicator.dart';
import 'package:sleep_tracker/routing/routes.dart';

/// Onboarding step 1 — Welcome.
///
/// Presents the app value proposition and lets the user begin setup
/// (or skip straight to login).
class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // ── Skip button ──────────────────────────────────────────────
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => context.go(Routes.login),
                style: TextButton.styleFrom(
                  foregroundColor: colorScheme.onSurface.withAlpha(140),
                  padding: const EdgeInsets.fromLTRB(16, 12, 20, 4),
                ),
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontWeight: FontWeight.w500,
                    fontVariations: <FontVariation>[FontVariation('wght', 500)],
                    fontSize: 14,
                  ),
                ),
              ),
            ),

            // ── Main content ─────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Hero illustration
                    const _SleepHeroIllustration(),

                    const SizedBox(height: 40),

                    // Title
                    Text(
                      'Welcome to Rise',
                      textAlign: TextAlign.center,
                      style: textTheme.displaySmall?.copyWith(
                        fontFamily: 'Lora',
                        fontWeight: FontWeight.w700,
                        fontVariations: const <FontVariation>[FontVariation('wght', 700)],
                        fontSize: 32,
                        color: colorScheme.onSurface,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Subtitle
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'Track your sleep, pay off sleep debt,\nfeel amazing',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          fontFamily: 'Raleway',
                          fontWeight: FontWeight.w400,
                          color: colorScheme.onSurface.withAlpha(153), // ~60 %
                          height: 1.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Pagination dots
                    OnboardingPageIndicator(
                      pageCount: 3,
                      activePage: 0,
                      activeColor: colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ),

            // ── CTA button ───────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () => context.go(Routes.onboardingGoals),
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
                    'Get Started',
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontWeight: FontWeight.w600,
                      fontVariations: <FontVariation>[FontVariation('wght', 600)],
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Sleep Hero Illustration
// ─────────────────────────────────────────────────────────────────────────────

/// Custom vector illustration — moon, stars and sleep waves — that lives
/// entirely in Flutter so it works offline and stays consistent with the theme.
class _SleepHeroIllustration extends StatelessWidget {
  const _SleepHeroIllustration();

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 280, maxHeight: 280),
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          decoration: BoxDecoration(
            color: primary.withAlpha(18), // ~7 % — matches primary/5
            borderRadius: BorderRadius.circular(40),
          ),
          child: CustomPaint(
            painter: _IllustrationPainter(primary: primary, isDark: isDark),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Moon
                  Icon(
                    Icons.bedtime_rounded,
                    size: 72,
                    color: primary,
                  ),
                  const SizedBox(height: 8),
                  // Zzz
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ZzzChar(size: 14, color: primary.withAlpha(180)),
                      const SizedBox(width: 2),
                      _ZzzChar(size: 18, color: primary.withAlpha(210)),
                      const SizedBox(width: 2),
                      _ZzzChar(size: 24, color: primary),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Paints scattered star dots in the background of the illustration.
class _IllustrationPainter extends CustomPainter {
  const _IllustrationPainter({required this.primary, required this.isDark});

  final Color primary;
  final bool isDark;

  static const List<(double, double, double)> _stars = [
    (0.12, 0.14, 3.0),
    (0.88, 0.10, 2.5),
    (0.22, 0.80, 2.0),
    (0.80, 0.70, 2.5),
    (0.50, 0.10, 1.5),
    (0.92, 0.45, 2.0),
    (0.06, 0.52, 1.8),
    (0.60, 0.85, 1.5),
    (0.38, 0.15, 1.2),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = primary.withAlpha(75)
      ..style = PaintingStyle.fill;

    for (final (x, y, r) in _stars) {
      canvas.drawCircle(Offset(size.width * x, size.height * y), r, paint);
    }

    // Subtle arc arc below the moon icon — represents a sleep wave.
    final wavePaint = Paint()
      ..color = primary.withAlpha(38)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final waveRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.68),
      width: size.width * 0.55,
      height: size.height * 0.14,
    );
    canvas.drawArc(waveRect, math.pi, math.pi, false, wavePaint);

    final waveRect2 = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.74),
      width: size.width * 0.38,
      height: size.height * 0.10,
    );
    canvas.drawArc(waveRect2, math.pi, math.pi, false, wavePaint);
  }

  @override
  bool shouldRepaint(covariant _IllustrationPainter old) =>
      old.primary != primary || old.isDark != isDark;
}

/// A single "Z" character styled as a bold label.
class _ZzzChar extends StatelessWidget {
  const _ZzzChar({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Text(
        'z',
        style: TextStyle(
          fontFamily: 'Lora',
          fontSize: size,
          fontWeight: FontWeight.w700,
          fontVariations: const <FontVariation>[FontVariation('wght', 700)],
          color: color,
          height: 1,
        ),
      );
}
