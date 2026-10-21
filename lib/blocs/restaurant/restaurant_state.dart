import 'package:equatable/equatable.dart';
import '../../data/models/restaurant_model.dart';
import '../../data/models/dish_model.dart';

class RestaurantState extends Equatable {
  final RestaurantModel? currentRestaurant;
  final List<DishModel> dishes;
  final double todayRevenue;
  final int activeOrdersCount;
  final double averageRating;
  final String activeTemplateId;

  const RestaurantState({
    this.currentRestaurant,
    this.dishes = const [],
    this.todayRevenue = 142500.0,
    this.activeOrdersCount = 6,
    this.averageRating = 4.8,
    this.activeTemplateId = 'modern-bistro',
  });

  RestaurantState copyWith({
    RestaurantModel? currentRestaurant,
    List<DishModel>? dishes,
    double? todayRevenue,
    int? activeOrdersCount,
    double? averageRating,
    String? activeTemplateId,
  }) {
    return RestaurantState(
      currentRestaurant: currentRestaurant ?? this.currentRestaurant,
      dishes: dishes ?? this.dishes,
      todayRevenue: todayRevenue ?? this.todayRevenue,
      activeOrdersCount: activeOrdersCount ?? this.activeOrdersCount,
      averageRating: averageRating ?? this.averageRating,
      activeTemplateId: activeTemplateId ?? this.activeTemplateId,
    );
  }

  @override
  List<Object?> get props => [
        currentRestaurant,
        dishes,
        todayRevenue,
        activeOrdersCount,
        averageRating,
        activeTemplateId,
      ];
}
