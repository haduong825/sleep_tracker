import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

/// Home screen - currently wraps DashboardScreen
/// TODO: Add bottom navigation when more screens are ready
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DashboardScreen();
  }
}
