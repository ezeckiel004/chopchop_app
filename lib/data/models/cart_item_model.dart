import 'dish_model.dart';

class CartItemModel {
  final DishModel dish;
  final int quantity;
  final String selectedSize;
  final List<String> selectedOptions;
  final String distance;

  const CartItemModel({
    required this.dish,
    this.quantity = 1,
    this.selectedSize = '480g',
    this.selectedOptions = const [],
    this.distance = '1 Km',
  });

  double get totalPrice => dish.price * quantity;

  CartItemModel copyWith({
    DishModel? dish,
    int? quantity,
    String? selectedSize,
    List<String>? selectedOptions,
    String? distance,
  }) {
    return CartItemModel(
      dish: dish ?? this.dish,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedOptions: selectedOptions ?? this.selectedOptions,
      distance: distance ?? this.distance,
    );
  }
}
