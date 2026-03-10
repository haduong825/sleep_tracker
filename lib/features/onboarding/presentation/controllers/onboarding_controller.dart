import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'onboarding_controller.g.dart';

/// Onboarding state — plain immutable class (no external deps).
class OnboardingState {
  const OnboardingState({
    this.sleepGoalHours = 8.0,
    this.wakeTime = const TimeOfDay(hour: 7, minute: 30),
    this.bedtimeReminders = true,
    this.wakeUpAlerts = true,
    this.energyPeakAlerts = true,
  });

  final double sleepGoalHours;
  final TimeOfDay wakeTime;
  final bool bedtimeReminders;
  final bool wakeUpAlerts;
  final bool energyPeakAlerts;

  /// Computed bedtime based on wake time minus goal hours.
  TimeOfDay get bedTime {
    final totalMinutes =
        wakeTime.hour * 60 + wakeTime.minute - (sleepGoalHours * 60).round();
    final normalised = ((totalMinutes % 1440) + 1440) % 1440;
    return TimeOfDay(hour: normalised ~/ 60, minute: normalised % 60);
  }

  String _formatTime(TimeOfDay t) {
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final minute = t.minute.toString().padLeft(2, '0');
    final period = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  String get bedTimeFormatted => _formatTime(bedTime);
  String get wakeTimeFormatted => _formatTime(wakeTime);

  /// E.g. "8 hours" or "7 h 30 min".
  String get sleepGoalFormatted {
    final hours = sleepGoalHours.floor();
    final mins = ((sleepGoalHours - hours) * 60).round();
    if (mins == 0) return '$hours hours';
    return '${hours}h ${mins}min';
  }

  OnboardingState copyWith({
    double? sleepGoalHours,
    TimeOfDay? wakeTime,
    bool? bedtimeReminders,
    bool? wakeUpAlerts,
    bool? energyPeakAlerts,
  }) {
    return OnboardingState(
      sleepGoalHours: sleepGoalHours ?? this.sleepGoalHours,
      wakeTime: wakeTime ?? this.wakeTime,
      bedtimeReminders: bedtimeReminders ?? this.bedtimeReminders,
      wakeUpAlerts: wakeUpAlerts ?? this.wakeUpAlerts,
      energyPeakAlerts: energyPeakAlerts ?? this.energyPeakAlerts,
    );
  }
}

/// Controller for onboarding flow state.
/// `keepAlive` = true so values persist while navigating between onboarding steps.
@Riverpod(keepAlive: true)
class OnboardingController extends _$OnboardingController {
  @override
  OnboardingState build() => const OnboardingState();

  void setSleepGoalHours(double hours) =>
      state = state.copyWith(sleepGoalHours: hours);

  void toggleBedtimeReminders({required bool enabled}) =>
      state = state.copyWith(bedtimeReminders: enabled);

  void toggleWakeUpAlerts({required bool enabled}) =>
      state = state.copyWith(wakeUpAlerts: enabled);

  void toggleEnergyPeakAlerts({required bool enabled}) =>
      state = state.copyWith(energyPeakAlerts: enabled);
}
