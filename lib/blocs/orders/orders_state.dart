import 'package:equatable/equatable.dart';
import '../../data/models/order_model.dart';

class OrdersState extends Equatable {
  final List<OrderModel> orders;
  final bool isLoading;
  final String? activeTrackingOrderId;

  const OrdersState({
    this.orders = const [],
    this.isLoading = false,
    this.activeTrackingOrderId,
  });

  OrderModel? get activeTrackingOrder {
    if (orders.isEmpty) return null;
    if (activeTrackingOrderId != null) {
      return orders.firstWhere(
        (o) => o.id == activeTrackingOrderId,
        orElse: () => orders.first,
      );
    }
    return orders.first;
  }

  OrdersState copyWith({
    List<OrderModel>? orders,
    bool? isLoading,
    String? activeTrackingOrderId,
  }) {
    return OrdersState(
      orders: orders ?? this.orders,
      isLoading: isLoading ?? this.isLoading,
      activeTrackingOrderId: activeTrackingOrderId ?? this.activeTrackingOrderId,
    );
  }

  @override
  List<Object?> get props => [orders, isLoading, activeTrackingOrderId];
}
