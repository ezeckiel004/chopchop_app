import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/animations/animated_tab_stack.dart';
import '../../core/widgets/custom_bottom_nav.dart';
import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_state.dart';
import '../../blocs/orders/orders_bloc.dart';
import '../../blocs/orders/orders_state.dart';
import 'home_screen.dart';
import '../search/search_screen.dart';
import '../cart/cart_screen.dart';
import '../orders/orders_list_screen.dart';
import '../profile/profile_screen.dart';

class MainNavigationShell extends StatefulWidget {
  final int initialIndex;
  const MainNavigationShell({super.key, this.initialIndex = 0});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  late int _currentIndex;

  final List<Widget> _screens = const [
    HomeScreen(),
    SearchScreen(),
    CartScreen(),
    OrdersListScreen(),
    ProfileScreen(),
  ];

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
    return Scaffold(
      extendBody: true,
      body: AnimatedTabStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BlocBuilder<CartBloc, CartState>(
        builder: (context, cartState) {
          return BlocBuilder<OrdersBloc, OrdersState>(
            builder: (context, ordersState) {
              return CustomBottomNav(
                currentIndex: _currentIndex,
                onTap: _onTabSelected,
                cartCount: cartState.totalItemsCount,
                ordersCount: ordersState.orders.where((o) => o.status != null).length,
              );
            },
          );
        },
      ),
    );
  }
}
