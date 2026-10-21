import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/mock_data.dart';
import '../../data/models/cart_item_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState(items: MockData.initialCart)) {
    on<LoadCartEvent>(_onLoadCart);
    on<AddToCartEvent>(_onAddToCart);
    on<RemoveFromCartEvent>(_onRemoveFromCart);
    on<UpdateQuantityEvent>(_onUpdateQuantity);
    on<ApplyPromoCodeEvent>(_onApplyPromoCode);
    on<ClearCartEvent>(_onClearCart);
  }

  void _onLoadCart(LoadCartEvent event, Emitter<CartState> emit) {
    emit(state);
  }

  void _onAddToCart(AddToCartEvent event, Emitter<CartState> emit) {
    final existingIndex = state.items.indexWhere((i) => i.dish.id == event.dish.id);
    List<CartItemModel> updated = List.from(state.items);

    if (existingIndex >= 0) {
      final existing = updated[existingIndex];
      updated[existingIndex] = existing.copyWith(quantity: existing.quantity + event.quantity);
    } else {
      updated.add(CartItemModel(
        dish: event.dish,
        quantity: event.quantity,
        selectedSize: event.selectedSize,
      ));
    }
    emit(state.copyWith(items: updated, message: '${event.dish.name} ajouté au panier'));
  }

  void _onRemoveFromCart(RemoveFromCartEvent event, Emitter<CartState> emit) {
    final updated = state.items.where((i) => i.dish.id != event.dishId).toList();
    emit(state.copyWith(items: updated));
  }

  void _onUpdateQuantity(UpdateQuantityEvent event, Emitter<CartState> emit) {
    if (event.quantity <= 0) {
      add(RemoveFromCartEvent(event.dishId));
      return;
    }
    final updated = state.items.map((i) {
      if (i.dish.id == event.dishId) {
        return i.copyWith(quantity: event.quantity);
      }
      return i;
    }).toList();
    emit(state.copyWith(items: updated));
  }

  void _onApplyPromoCode(ApplyPromoCodeEvent event, Emitter<CartState> emit) {
    final promo = MockData.promoCodes.cast().firstWhere(
      (p) => p.code.toUpperCase() == event.code.trim().toUpperCase(),
      orElse: () => null,
    );

    if (promo != null) {
      emit(state.copyWith(appliedPromo: promo, message: 'Code promo appliqué (-${promo.discountPercent}%)'));
    } else {
      emit(state.copyWith(message: 'Code promo invalide'));
    }
  }

  void _onClearCart(ClearCartEvent event, Emitter<CartState> emit) {
    emit(const CartState(items: []));
  }
}
