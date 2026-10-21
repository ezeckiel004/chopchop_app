import 'package:equatable/equatable.dart';
import '../../data/models/order_model.dart';

abstract class OrdersEvent extends Equatable {
  const OrdersEvent();
  @override
  List<Object?> get props => [];
}

class LoadOrdersEvent extends OrdersEvent {}

class PlaceOrderEvent extends OrdersEvent {
  final OrderModel order;
  const PlaceOrderEvent(this.order);
  @override
  List<Object?> get props => [order];
}

class CreateOrder extends PlaceOrderEvent {
  const CreateOrder(super.order);
}

class UpdateOrderStatusEvent extends OrdersEvent {
  final String orderId;
  final OrderStatus newStatus;
  const UpdateOrderStatusEvent({required this.orderId, required this.newStatus});
  @override
  List<Object?> get props => [orderId, newStatus];
}

class UpdateOrderStatus extends UpdateOrderStatusEvent {
  const UpdateOrderStatus(String orderId, OrderStatus newStatus)
      : super(orderId: orderId, newStatus: newStatus);
}

class SimulateOrderProgressEvent extends OrdersEvent {
  final String orderId;
  const SimulateOrderProgressEvent(this.orderId);
  @override
  List<Object?> get props => [orderId];
}

class SimulateNextStatus extends SimulateOrderProgressEvent {
  const SimulateNextStatus(super.orderId);
}
