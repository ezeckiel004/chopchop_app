import 'package:equatable/equatable.dart';
import '../../data/models/dish_model.dart';

abstract class RestaurantEvent extends Equatable {
  const RestaurantEvent();
  @override
  List<Object?> get props => [];
}

class LoadRestaurantDataEvent extends RestaurantEvent {}

class ToggleDishAvailabilityEvent extends RestaurantEvent {
  final String dishId;
  const ToggleDishAvailabilityEvent(this.dishId);
  @override
  List<Object?> get props => [dishId];
}

class AddDishEvent extends RestaurantEvent {
  final DishModel dish;
  const AddDishEvent(this.dish);
  @override
  List<Object?> get props => [dish];
}

class DeleteDishEvent extends RestaurantEvent {
  final String dishId;
  const DeleteDishEvent(this.dishId);
  @override
  List<Object?> get props => [dishId];
}

class UpdateRestaurantTemplateEvent extends RestaurantEvent {
  final String templateId;
  const UpdateRestaurantTemplateEvent(this.templateId);
  @override
  List<Object?> get props => [templateId];
}

class SettleCashDeliveryEvent extends RestaurantEvent {
  final String orderId;
  const SettleCashDeliveryEvent(this.orderId);
  @override
  List<Object?> get props => [orderId];
}

class ToggleRestaurantOpenStatusEvent extends RestaurantEvent {}
