import 'dart:io';
import 'package:chopchop_app/blocs/auth/auth_bloc.dart';
import 'package:chopchop_app/blocs/cart/cart_bloc.dart';
import 'package:chopchop_app/blocs/driver/driver_bloc.dart';
import 'package:chopchop_app/blocs/orders/orders_bloc.dart';
import 'package:chopchop_app/blocs/orders/orders_event.dart';
import 'package:chopchop_app/blocs/reservation/reservation_bloc.dart';
import 'package:chopchop_app/blocs/restaurant/restaurant_bloc.dart';
import 'package:chopchop_app/blocs/restaurant/restaurant_event.dart';
import 'package:chopchop_app/data/models/order_model.dart';
import 'package:chopchop_app/data/models/reservation_model.dart';
import 'package:chopchop_app/features/restaurant_dashboard/restaurant_navigation_shell.dart';
import 'package:chopchop_app/features/restaurant_dashboard/widgets/restaurant_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return _FakeHttpClient();
  }
}

class _FakeHttpClient implements HttpClient {
  @override
  bool autoUncompress = false;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    return super.noSuchMethod(invocation);
  }
}

void main() {
  setUpAll(() {
    HttpOverrides.global = _TestHttpOverrides();
  });

  group('RestaurantBloc Tests', () {
    test('Toggle dish availability changes isAvailable state', () {
      final bloc = RestaurantBloc();
      final initialDish = bloc.state.dishes.first;
      final initialAvailability = initialDish.isAvailable;

      bloc.add(ToggleDishAvailabilityEvent(initialDish.id));

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          final updated = state.dishes.firstWhere((d) => d.id == initialDish.id);
          return updated.isAvailable == !initialAvailability;
        })),
      );
    });

    test('Toggle open/closed status changes isOpen in state', () {
      final bloc = RestaurantBloc();
      final initialStatus = bloc.state.isOpen;

      bloc.add(ToggleRestaurantOpenStatusEvent());

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          return state.isOpen == !initialStatus;
        })),
      );
    });
  });

  group('ReservationBloc Tests', () {
    test('Confirm reservation changes status to confirmed', () {
      final bloc = ReservationBloc();
      final target = bloc.state.reservations.first;

      bloc.add(ConfirmReservationEvent(target.id));

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          final res = state.reservations.firstWhere((r) => r.id == target.id);
          return res.status == ReservationStatus.confirmed;
        })),
      );
    });
  });

  group('OrdersBloc 1-tap transition tests', () {
    test('Advance order from pending to preparing', () {
      final bloc = OrdersBloc();
      final order = bloc.state.orders.first;

      bloc.add(UpdateOrderStatusEvent(orderId: order.id, newStatus: OrderStatus.preparing));

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          final updated = state.orders.firstWhere((o) => o.id == order.id);
          return updated.status == OrderStatus.preparing;
        })),
      );
    });
  });

  group('RestaurantBottomNav Widget Tests', () {
    testWidgets('Renders active tab label and icons for Manager and Staff', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: RestaurantBottomNav(
              currentIndex: 0,
              isManager: true,
              onTap: (_) {},
            ),
          ),
        ),
      );

      // Selected tab shows label
      expect(find.text('Cuisine'), findsOneWidget);
      // Other tabs show icons
      expect(find.byIcon(Icons.restaurant_menu_outlined), findsOneWidget);
      expect(find.byIcon(Icons.table_restaurant_outlined), findsOneWidget);
      expect(find.byIcon(Icons.account_balance_wallet_outlined), findsOneWidget);
      expect(find.byIcon(Icons.grid_view_outlined), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: RestaurantBottomNav(
              currentIndex: 1,
              isManager: false,
              onTap: (_) {},
            ),
          ),
        ),
      );

      // Selected tab 1 (Menu) shows label
      expect(find.text('Menu'), findsOneWidget);
      expect(find.byIcon(Icons.soup_kitchen_outlined), findsOneWidget);
      expect(find.byIcon(Icons.groups_outlined), findsOneWidget);
      expect(find.byIcon(Icons.account_balance_wallet_outlined), findsNothing);
    });
  });
}
