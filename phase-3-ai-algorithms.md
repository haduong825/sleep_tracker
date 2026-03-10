# Phase 3: AI/ML Algorithms

## Goal
Implement sleep need calculation algorithm (age-based + pattern analysis) and sleep debt tracking with 14-day rolling sum.

## Tasks

- [ ] **Create sleep need calculator**  
  Create `lib/core/domain/usecases/calculate_sleep_need.dart`  
  Implement baseline: age < 18 → 9h, age < 26 → 8.5h, age < 65 → 8h, else 7.5h  
  → Verify: Unit test: user age 30 returns Duration(hours: 8)

- [ ] **Add pattern-based refinement**  
  After 7+ logs, analyze quality ratings and adjust sleep need ±0.5h  
  Store confidence score (0-100%) based on data points  
  → Verify: After 7 logs with good quality, sleep need adjusts from 8h to 8.25h

- [ ] **Implement SleepDebtCalculator**  
  Create `lib/features/sleep_debt/domain/entities/sleep_debt_calculator.dart`  
  Methods: calculateDailyDebt(), calculateCumulativeDebt(last14Days)  
  → Verify: Unit test: 7h sleep with 8h need = Duration(hours: 1) debt

- [ ] **Build debt dashboard UI**  
  Create `lib/features/sleep_debt/presentation/debt_dashboard.dart`  
  Large circular indicator showing cumulative debt in hours  
  Color-coded: < 5h green, < 10h yellow, < 15h orange, 15h+ red  
  → Verify: Dashboard shows "5.2h debt" with yellow/orange color

- [ ] **Add debt trend graph**  
  Use fl_chart to create 14-day line graph  
  X-axis: dates, Y-axis: cumulative debt in hours  
  → Verify: Graph displays debt trend for past 14 days

- [ ] **Implement severity levels**  
  Create DebtLevel enum (optimal, moderate, high, critical)  
  Add recovery recommendations based on level  
  → Verify: High debt (12h) shows "Sleep 9h tonight to start recovering"

## Done When

- [ ] Sleep need calculates on first login using age-based baseline
- [ ] Sleep need refines after 7+ days of sleep logs (pattern analysis)
- [ ] Debt dashboard shows current cumulative debt (14-day rolling sum)
- [ ] Debt severity level displays with appropriate color (green/yellow/orange/red)
- [ ] 14-day debt graph visualizes trend
- [ ] Recovery recommendations appear based on debt level

## Notes

**Timeline:** Weeks 9-12 (May 2026)  
**Algorithm Reference:** ROADMAP lines 300-400 (Dart code examples provided)  
**Testing:** CRITICAL - unit tests for calculateBaselineSleepNeed(), calculateDailyDebt(), calculateCumulativeDebt(), getDebtLevel()  
**Dependencies:** fl_chart (0.66.0)  
**Database:** Add calculated_sleep_need column to profiles table
