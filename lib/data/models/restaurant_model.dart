import 'dish_model.dart';

class RestaurantModel {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final String coverUrl;
  final String address;
  final String city;
  final String phone;
  final double rating;
  final String reviewCount;
  final String deliveryTime;
  final double deliveryFee;
  final String speciality;
  final String templateId; // modern-bistro, gourmet-luxe, street-bold, zen-minimal
  final List<DishModel> dishes;

  const RestaurantModel({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.coverUrl,
    required this.address,
    required this.city,
    required this.phone,
    this.rating = 4.8,
    this.reviewCount = '120+',
    this.deliveryTime = '20-30 min',
    this.deliveryFee = 1000.0,
    required this.speciality,
    this.templateId = 'modern-bistro',
    this.dishes = const [],
  });

  String get bannerUrl => coverUrl;
  List<String> get cuisineTypes => [speciality, 'Traditionnel', 'Fait Maison'];
  String get deliveryFeeFormatted => deliveryFee == 0 ? 'Gratuit' : '${deliveryFee.toInt()} FCFA';

  RestaurantModel copyWith({
    String? id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverUrl,
    String? address,
    String? city,
    String? phone,
    double? rating,
    String? reviewCount,
    String? deliveryTime,
    double? deliveryFee,
    String? speciality,
    String? templateId,
    List<DishModel>? dishes,
  }) {
    return RestaurantModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      logoUrl: logoUrl ?? this.logoUrl,
      coverUrl: coverUrl ?? this.coverUrl,
      address: address ?? this.address,
      city: city ?? this.city,
      phone: phone ?? this.phone,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      speciality: speciality ?? this.speciality,
      templateId: templateId ?? this.templateId,
      dishes: dishes ?? this.dishes,
    );
  }
}
