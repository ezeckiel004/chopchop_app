import 'package:flutter/material.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';

class RestaurantBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isManager;
  final int pendingOrdersCount;
  final int pendingReservationsCount;

  const RestaurantBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.isManager = true,
    this.pendingOrdersCount = 0,
    this.pendingReservationsCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = AppColors.card(context);
    final borderColor = AppColors.borderCol(context);

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(34),
        border: Border.all(
          color: isDark ? borderColor : Colors.transparent,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.35 : 0.08),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: isManager
            ? _buildManagerNavItems(context)
            : _buildStaffNavItems(context),
      ),
    );
  }

  List<Widget> _buildManagerNavItems(BuildContext context) {
    return [
      _buildNavItem(
        context: context,
        index: 0,
        icon: Icons.soup_kitchen_outlined,
        activeIcon: Icons.soup_kitchen_rounded,
        label: context.tr('nav_kitchen'),
        badgeCount: pendingOrdersCount,
      ),
      _buildNavItem(
        context: context,
        index: 1,
        icon: Icons.restaurant_menu_outlined,
        activeIcon: Icons.restaurant_menu_rounded,
        label: context.tr('nav_menu'),
      ),
      _buildNavItem(
        context: context,
        index: 2,
        icon: Icons.table_restaurant_outlined,
        activeIcon: Icons.table_restaurant_rounded,
        label: context.tr('nav_reservations'),
        badgeCount: pendingReservationsCount,
      ),
      _buildNavItem(
        context: context,
        index: 3,
        icon: Icons.account_balance_wallet_outlined,
        activeIcon: Icons.account_balance_wallet_rounded,
        label: context.tr('nav_finances'),
      ),
      _buildNavItem(
        context: context,
        index: 4,
        icon: Icons.grid_view_outlined,
        activeIcon: Icons.grid_view_rounded,
        label: context.tr('nav_more'),
      ),
    ];
  }

  List<Widget> _buildStaffNavItems(BuildContext context) {
    return [
      _buildNavItem(
        context: context,
        index: 0,
        icon: Icons.soup_kitchen_outlined,
        activeIcon: Icons.soup_kitchen_rounded,
        label: context.tr('nav_kitchen'),
        badgeCount: pendingOrdersCount,
      ),
      _buildNavItem(
        context: context,
        index: 1,
        icon: Icons.restaurant_menu_outlined,
        activeIcon: Icons.restaurant_menu_rounded,
        label: context.tr('nav_menu'),
      ),
      _buildNavItem(
        context: context,
        index: 2,
        icon: Icons.groups_outlined,
        activeIcon: Icons.groups_rounded,
        label: context.tr('nav_more'),
      ),
    ];
  }

  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    int? badgeCount,
  }) {
    final isSelected = currentIndex == index;
    final unselectedColor = AppColors.subtext(context);

    return ScaleTap(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 14 : 8,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  isSelected ? activeIcon : icon,
                  color: isSelected ? Colors.white : unselectedColor,
                  size: 21,
                ),
                if (!isSelected && badgeCount != null && badgeCount > 0)
                  Positioned(
                    top: -5,
                    right: -7,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints:
                          const BoxConstraints(minWidth: 16, minHeight: 16),
                      child: Text(
                        badgeCount > 9 ? '9+' : '$badgeCount',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            if (isSelected) ...[
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 11.5,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
