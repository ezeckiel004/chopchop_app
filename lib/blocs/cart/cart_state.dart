import 'package:equatable/equatable.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/models/promo_code_model.dart';

class CartState extends Equatable {
  final List<CartItemModel> items;
  final PromoCodeModel? appliedPromo;
  final double deliveryFee;
  final double tax;
  final String? message;

  const CartState({
    this.items = const [],
    this.appliedPromo,
    this.deliveryFee = 1000.0,
    this.tax = 0.0,
    this.message,
  });

  int get totalItemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get discountAmount {
    if (appliedPromo == null) return 0.0;
    final disc = subtotal * (appliedPromo!.discountPercent / 100.0);
    return disc > appliedPromo!.maxDiscount ? appliedPromo!.maxDiscount : disc;
  }

  double get discount => discountAmount;

  String? get restaurantId => items.isNotEmpty ? items.first.dish.restaurantId : null;
  String? get restaurantName => items.isNotEmpty ? items.first.dish.restaurantName : null;

  double get totalPayment => (subtotal - discountAmount + deliveryFee + tax).clamp(0.0, double.infinity);

  CartState copyWith({
    List<CartItemModel>? items,
    PromoCodeModel? appliedPromo,
    double? deliveryFee,
    double? tax,
    String? message,
  }) {
    return CartState(
      items: items ?? this.items,
      appliedPromo: appliedPromo ?? this.appliedPromo,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      tax: tax ?? this.tax,
      message: message,
    );
  }

  @override
  List<Object?> get props => [items, appliedPromo, deliveryFee, tax, message];
}
