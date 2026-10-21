import 'cart_item_model.dart';

enum OrderStatus {
  pending, // En attente
  confirmed, // Confirmée
  preparing, // En préparation
  ready, // Prête
  delivering, // En livraison
  onTheWay, // En route
  delivered, // Livrée
  cancelled, // Annulée
}

enum OrderType {
  delivery, // Livraison
  takeaway, // À emporter
  dineIn, // Sur place (QR Table)
}

enum PaymentMethod {
  wave,
  orangeMoney,
  mtnMoney,
  moovMoney,
  cash,
  card,
}

class OrderModel {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final String customerName;
  final String customerPhone;
  final String deliveryAddress;
  final List<CartItemModel> items;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double discount;
  final double total;
  final OrderStatus status;
  final OrderType type;
  final PaymentMethod paymentMethod;
  final bool isCashPaid;
  final bool isCashSettledToRestaurant;
  final String? tableNumber;
  final String? customerNotes;
  final DateTime createdAt;

  const OrderModel({
    required this.id,
    required this.restaurantId,
    required this.restaurantName,
    this.customerName = 'Client ChopChop',
    this.customerPhone = '+221 77 000 00 00',
    String? deliveryAddress,
    required this.items,
    required this.subtotal,
    this.deliveryFee = 1000.0,
    this.tax = 0.0,
    this.discount = 0.0,
    required this.total,
    this.status = OrderStatus.pending,
    OrderType? type,
    OrderType? orderType,
    this.paymentMethod = PaymentMethod.wave,
    this.isCashPaid = false,
    this.isCashSettledToRestaurant = false,
    this.tableNumber,
    this.customerNotes,
    required this.createdAt,
  })  : deliveryAddress = deliveryAddress ?? 'Dakar, Sénégal',
        type = type ?? orderType ?? OrderType.delivery;

  OrderType get orderType => type;

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'En attente';
      case OrderStatus.confirmed:
        return 'Confirmée';
      case OrderStatus.preparing:
        return 'En cuisine';
      case OrderStatus.ready:
        return 'Prête';
      case OrderStatus.delivering:
      case OrderStatus.onTheWay:
        return 'En livraison';
      case OrderStatus.delivered:
        return 'Livrée';
      case OrderStatus.cancelled:
        return 'Annulée';
    }
  }

  OrderModel copyWith({
    String? id,
    String? restaurantId,
    String? restaurantName,
    String? customerName,
    String? customerPhone,
    String? deliveryAddress,
    List<CartItemModel>? items,
    double? subtotal,
    double? deliveryFee,
    double? tax,
    double? discount,
    double? total,
    OrderStatus? status,
    OrderType? type,
    PaymentMethod? paymentMethod,
    bool? isCashPaid,
    bool? isCashSettledToRestaurant,
    String? tableNumber,
    String? customerNotes,
    DateTime? createdAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      tax: tax ?? this.tax,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      status: status ?? this.status,
      type: type ?? this.type,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isCashPaid: isCashPaid ?? this.isCashPaid,
      isCashSettledToRestaurant: isCashSettledToRestaurant ?? this.isCashSettledToRestaurant,
      tableNumber: tableNumber ?? this.tableNumber,
      customerNotes: customerNotes ?? this.customerNotes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
