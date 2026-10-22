import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_event.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/orders/orders_bloc.dart';
import '../../blocs/orders/orders_state.dart';
import '../../blocs/reservation/reservation_bloc.dart';
import '../../blocs/restaurant/restaurant_bloc.dart';
import '../../blocs/restaurant/restaurant_event.dart';
import '../../blocs/restaurant/restaurant_state.dart';
import '../../core/animations/animated_tab_stack.dart';
import '../../core/animations/page_transitions.dart';
import '../../core/animations/scale_tap.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/order_model.dart';
import '../../data/models/reservation_model.dart';
import '../../data/models/user_model.dart';
import '../chat/chat_screen.dart';
import '../home/main_navigation_shell.dart';
import 'subpages/restaurant_notifications_screen.dart';
import 'tabs/restaurant_finance_tab.dart';
import 'tabs/restaurant_live_orders_tab.dart';
import 'tabs/restaurant_menu_tab.dart';
import 'tabs/restaurant_more_tab.dart';
import 'tabs/restaurant_reservations_tab.dart';
import 'widgets/restaurant_bottom_nav.dart';

class RestaurantNavigationShell extends StatefulWidget {
  final int initialIndex;

  const RestaurantNavigationShell({super.key, this.initialIndex = 0});

  @override
  State<RestaurantNavigationShell> createState() => _RestaurantNavigationShellState();
}

class _RestaurantNavigationShellState extends State<RestaurantNavigationShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onTabSelected(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final isManager = authState is Authenticated ? authState.user.role == UserRole.manager : true;

        final List<Widget> screens = isManager
            ? const [
                RestaurantLiveOrdersTab(),
                RestaurantMenuTab(),
                RestaurantReservationsTab(),
                RestaurantFinanceTab(),
                RestaurantMoreTab(isManager: true),
              ]
            : const [
                RestaurantLiveOrdersTab(),
                RestaurantMenuTab(),
                RestaurantMoreTab(isManager: false),
              ];

        // Ensure current index is within bounds when switching roles
        final safeIndex = _currentIndex >= screens.length ? 0 : _currentIndex;

        return BlocBuilder<RestaurantBloc, RestaurantState>(
          builder: (context, restState) {
            return BlocBuilder<OrdersBloc, OrdersState>(
              builder: (context, ordersState) {
                return BlocBuilder<ReservationBloc, ReservationState>(
                  builder: (context, resState) {
                    final pendingOrdersCount = ordersState.orders
                        .where((o) => o.status == OrderStatus.pending || o.status == OrderStatus.preparing)
                        .length;

                    final pendingReservationsCount = resState.reservations
                        .where((r) => r.status == ReservationStatus.pending)
                        .length;

                    return Scaffold(
                      backgroundColor: AppColors.background,
                      extendBody: true,
                      appBar: AppBar(
                        backgroundColor: Colors.white,
                        elevation: 0.5,
                        leading: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ScaleTap(
                            onTap: () {
                              context.read<AuthBloc>().add(SwitchRole(UserRole.client));
                              Navigator.pushAndRemoveUntil(
                                context,
                                FadeSlidePageRoute(page: const MainNavigationShell()),
                                (r) => false,
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.swap_horiz_rounded,
                                size: 20,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    restState.currentRestaurant?.name ?? 'Le Dakar Gourmand',
                                    style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                ScaleTap(
                                  onTap: () {
                                    context.read<RestaurantBloc>().add(ToggleRestaurantOpenStatusEvent());
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: restState.isOpen ? Colors.green.shade50 : Colors.red.shade50,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: restState.isOpen ? Colors.green.shade300 : Colors.red.shade300,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 6,
                                          height: 6,
                                          decoration: BoxDecoration(
                                            color: restState.isOpen ? Colors.green : Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          restState.isOpen ? 'Ouvert' : 'Fermé',
                                          style: GoogleFonts.poppins(
                                            fontSize: 9.5,
                                            fontWeight: FontWeight.w700,
                                            color: restState.isOpen ? Colors.green.shade800 : Colors.red.shade800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              isManager ? 'Espace Gérant • Plateau' : 'Espace Staff Cuisine • Plateau',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        actions: [
                          IconButton(
                            icon: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary),
                            onPressed: () {
                              Navigator.push(
                                context,
                                FadeSlidePageRoute(page: const RestaurantNotificationsScreen()),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.textPrimary),
                            onPressed: () {
                              Navigator.push(
                                context,
                                FadeSlidePageRoute(page: const ChatScreen(title: 'Chat Clients & Staff')),
                              );
                            },
                          ),
                        ],
                      ),
                      body: AnimatedTabStack(
                        index: safeIndex,
                        children: screens,
                      ),
                      bottomNavigationBar: RestaurantBottomNav(
                        currentIndex: safeIndex,
                        onTap: _onTabSelected,
                        isManager: isManager,
                        pendingOrdersCount: pendingOrdersCount,
                        pendingReservationsCount: pendingReservationsCount,
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
