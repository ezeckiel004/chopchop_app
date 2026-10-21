import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/mock_data.dart';
import '../../data/models/order_model.dart';
import 'orders_event.dart';
import 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc() : super(OrdersState(orders: MockData.mockOrders)) {
    on<LoadOrdersEvent>(_onLoadOrders);
    on<PlaceOrderEvent>(_onPlaceOrder);
    on<UpdateOrderStatusEvent>(_onUpdateOrderStatus);
    on<SimulateOrderProgressEvent>(_onSimulateOrderProgress);
  }

  void _onLoadOrders(LoadOrdersEvent event, Emitter<OrdersState> emit) {
    emit(state.copyWith(orders: MockData.mockOrders));
  }

  void _onPlaceOrder(PlaceOrderEvent event, Emitter<OrdersState> emit) {
    final updated = [event.order, ...state.orders];
    MockData.mockOrders.insert(0, event.order);
    emit(state.copyWith(
      orders: updated,
      activeTrackingOrderId: event.order.id,
    ));
  }

  void _onUpdateOrderStatus(UpdateOrderStatusEvent event, Emitter<OrdersState> emit) {
    final updated = state.orders.map((o) {
      if (o.id == event.orderId) {
        return o.copyWith(status: event.newStatus);
      }
      return o;
    }).toList();
    emit(state.copyWith(orders: updated));
  }

  Future<void> _onSimulateOrderProgress(SimulateOrderProgressEvent event, Emitter<OrdersState> emit) async {
    final order = state.orders.firstWhere((o) => o.id == event.orderId);
    OrderStatus next;
    switch (order.status) {
      case OrderStatus.pending:
      case OrderStatus.confirmed:
        next = OrderStatus.preparing;
        break;
      case OrderStatus.preparing:
        next = OrderStatus.ready;
        break;
      case OrderStatus.ready:
        next = OrderStatus.delivering;
        break;
      case OrderStatus.delivering:
      case OrderStatus.onTheWay:
        next = OrderStatus.delivered;
        break;
      case OrderStatus.delivered:
      case OrderStatus.cancelled:
        return;
    }
    add(UpdateOrderStatusEvent(orderId: event.orderId, newStatus: next));
  }
}
