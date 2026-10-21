import 'package:equatable/equatable.dart';
import '../../data/models/dish_model.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object?> get props => [];
}

class LoadCartEvent extends CartEvent {}

class AddToCartEvent extends CartEvent {
  final DishModel dish;
  final int quantity;
  final String selectedSize;
  const AddToCartEvent({required this.dish, this.quantity = 1, this.selectedSize = '480g'});
  @override
  List<Object?> get props => [dish, quantity, selectedSize];
}

typedef AddToCart = AddToCartEvent;

class RemoveFromCartEvent extends CartEvent {
  final String dishId;
  const RemoveFromCartEvent(this.dishId);
  @override
  List<Object?> get props => [dishId];
}

typedef RemoveFromCart = RemoveFromCartEvent;

class UpdateQuantityEvent extends CartEvent {
  final String dishId;
  final int quantity;
  const UpdateQuantityEvent({required this.dishId, required this.quantity});
  @override
  List<Object?> get props => [dishId, quantity];
}

typedef UpdateQuantity = UpdateQuantityEvent;

class ApplyPromoCodeEvent extends CartEvent {
  final String code;
  const ApplyPromoCodeEvent(this.code);
  @override
  List<Object?> get props => [code];
}

typedef ApplyPromoCode = ApplyPromoCodeEvent;

class ClearCartEvent extends CartEvent {}

typedef ClearCart = ClearCartEvent;
