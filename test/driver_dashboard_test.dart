import 'dart:io';
import 'package:chopchop_app/blocs/driver/driver_bloc.dart';
import 'package:chopchop_app/blocs/driver/driver_event.dart';
import 'package:chopchop_app/data/models/delivery_model.dart';
import 'package:chopchop_app/features/driver/widgets/driver_bottom_nav.dart';
import 'package:flutter/material.dart';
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

  group('DriverBloc Tests', () {
    test('Toggle online status switches isOnline in state', () {
      final bloc = DriverBloc();
      final initial = bloc.state.isOnline;

      bloc.add(ToggleDriverOnlineStatusEvent());

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          return state.isOnline == !initial;
        })),
      );
    });

    test('Update delivery step updates mission step', () {
      final bloc = DriverBloc();
      final mission = bloc.state.missions.first;

      bloc.add(UpdateDeliveryStep(mission.id, DeliveryStep.atRestaurant));

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          final updated = state.missions.firstWhere((m) => m.id == mission.id);
          return updated.step == DeliveryStep.atRestaurant;
        })),
      );
    });

    test('Confirm cash received from customer updates mission', () {
      final bloc = DriverBloc();
      final mission = bloc.state.missions.first;

      bloc.add(ConfirmCashReceivedEvent(mission.id));

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          final updated = state.missions.firstWhere((m) => m.id == mission.id);
          return updated.isCashReceivedFromCustomer == true;
        })),
      );
    });

    test('Return cash to restaurant updates mission restitution', () {
      final bloc = DriverBloc();
      final mission = bloc.state.missions.first;

      bloc.add(ReturnCashToRestaurantEvent(mission.id));

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          final updated = state.missions.firstWhere((m) => m.id == mission.id);
          return updated.isCashReturnedToRestaurant == true;
        })),
      );
    });

    test('Request payout deducts from todayEarnings', () {
      final bloc = DriverBloc();
      final initialEarnings = bloc.state.todayEarnings;

      bloc.add(const RequestDriverPayoutEvent(amount: 5000, method: 'WAVE', phone: '770000000'));

      expectLater(
        bloc.stream,
        emits(predicate<dynamic>((state) {
          return state.todayEarnings == (initialEarnings - 5000);
        })),
      );
    });
  });

  group('DriverBottomNav Widget Tests', () {
    testWidgets('Renders all 4 driver tabs and shows active tab label', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: DriverBottomNav(
              currentIndex: 0,
              onTap: (_) {},
              activeMissionsCount: 2,
              cashAlertsCount: 1,
            ),
          ),
        ),
      );

      // Active tab 0 shows 'Missions' label
      expect(find.text('Missions'), findsOneWidget);
      // Other tabs show icons
      expect(find.byIcon(Icons.map_outlined), findsOneWidget);
      expect(find.byIcon(Icons.account_balance_wallet_outlined), findsOneWidget);
      expect(find.byIcon(Icons.person_outline_rounded), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: DriverBottomNav(
              currentIndex: 2,
              onTap: (_) {},
            ),
          ),
        ),
      );

      // Active tab 2 shows 'Gains & Cash' label
      expect(find.text('Gains & Cash'), findsOneWidget);
    });
  });
}
