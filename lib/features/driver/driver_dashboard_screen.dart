import 'package:flutter/material.dart';
import 'driver_navigation_shell.dart';

/// Legacy entry point redirected to the modular [DriverNavigationShell].
class DriverDashboardScreen extends StatelessWidget {
  final int initialIndex;
  const DriverDashboardScreen({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    return DriverNavigationShell(initialIndex: initialIndex);
  }
}
