import 'order_model.dart';

enum DeliveryStep {
  assigned, // Course assignée
  headingToRestaurant, // En route vers le restaurant
  goingToRestaurant, // Alias
  atRestaurant, // Arrivé au restaurant
  pickedUp, // Commande récupérée
  headingToCustomer, // En route vers le client
  deliveringToCustomer, // Alias
  delivered, // Livrée
  completed, // Alias
}

class DeliveryMissionModel {
  final String id;
  final OrderModel order;
  final DeliveryStep step;
  final String pickupAddress;
  final String dropoffAddress;
  final double distanceKm;
  final double driverEarnings; // Frais de livraison (revenu livreur)
  final double dishAmountToReturn; // Montant des mets à restituer au restaurant
  final bool isCashReceivedFromCustomer;
  final bool isCashReturnedToRestaurant;

  const DeliveryMissionModel({
    required this.id,
    required this.order,
    this.step = DeliveryStep.assigned,
    required this.pickupAddress,
    required this.dropoffAddress,
    this.distanceKm = 2.4,
    required this.driverEarnings,
    required this.dishAmountToReturn,
    this.isCashReceivedFromCustomer = false,
    this.isCashReturnedToRestaurant = false,
  });

  bool get isCashPayment => order.paymentMethod == PaymentMethod.cash;
  bool get isDishAmountRestituted => isCashReturnedToRestaurant;
  String get orderId => order.id;
  String get customerName => order.customerName;
  String get customerPhone => order.customerPhone;
  String get restaurantName => order.restaurantName;
  String get customerAddress => dropoffAddress;
  double get dishAmountOwedToRestaurant => dishAmountToReturn;
  double get deliveryFeeEarning => driverEarnings;
  String get distanceToRestaurant => '1.2 km';
  String get distanceToDestination => '$distanceKm km';

  DeliveryMissionModel copyWith({
    String? id,
    OrderModel? order,
    DeliveryStep? step,
    String? pickupAddress,
    String? dropoffAddress,
    double? distanceKm,
    double? driverEarnings,
    double? dishAmountToReturn,
    bool? isCashReceivedFromCustomer,
    bool? isCashReturnedToRestaurant,
  }) {
    return DeliveryMissionModel(
      id: id ?? this.id,
      order: order ?? this.order,
      step: step ?? this.step,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      dropoffAddress: dropoffAddress ?? this.dropoffAddress,
      distanceKm: distanceKm ?? this.distanceKm,
      driverEarnings: driverEarnings ?? this.driverEarnings,
      dishAmountToReturn: dishAmountToReturn ?? this.dishAmountToReturn,
      isCashReceivedFromCustomer: isCashReceivedFromCustomer ?? this.isCashReceivedFromCustomer,
      isCashReturnedToRestaurant: isCashReturnedToRestaurant ?? this.isCashReturnedToRestaurant,
    );
  }
}
