import 'package:flutter/material.dart';

/// Three-dot page indicator used on the Welcome screen.
///
/// The [activePage] dot is filled with [activeColor] (defaults to
/// `colorScheme.primary`); all others use [inactiveColor].
class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    super.key,
    required this.pageCount,
    required this.activePage,
    this.activeColor,
    this.inactiveColor,
    this.dotSize = 8.0,
    this.spacing = 6.0,
  });

  final int pageCount;
  final int activePage;
  final Color? activeColor;
  final Color? inactiveColor;
  final double dotSize;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final active = activeColor ?? colorScheme.primary;
    final inactive = inactiveColor ??
        (Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF334155) // slate-700
            : const Color(0xFFCBD5E1)); // slate-300

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(pageCount, (index) {
        final isActive = index == activePage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: isActive ? dotSize * 2.5 : dotSize,
          height: dotSize,
          margin: EdgeInsets.symmetric(horizontal: spacing / 2),
          decoration: BoxDecoration(
            color: isActive ? active : inactive,
            borderRadius: BorderRadius.circular(dotSize),
          ),
        );
      }),
    );
  }
}
