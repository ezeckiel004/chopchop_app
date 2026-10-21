import 'package:flutter/material.dart';
import 'restaurant_navigation_shell.dart';

/// Entry point redirected to the complete modular [RestaurantNavigationShell].
class RestaurantDashboardScreen extends StatelessWidget {
  final int initialIndex;
  const RestaurantDashboardScreen({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    return RestaurantNavigationShell(initialIndex: initialIndex);
  }
}
