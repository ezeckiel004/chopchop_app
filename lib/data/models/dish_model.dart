class DishModel {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final String categoryId;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final String reviewCount;
  final String badgeText;
  final String badgeType; // peach, mint, fiery, sweets
  final String calories;
  final String prepTime;
  final List<String> sizes;
  final String selectedSize;
  final bool isAvailable;
  final bool isFavorite;

  const DishModel({
    required this.id,
    required this.restaurantId,
    this.restaurantName = 'Le Dakar Gourmand',
    required this.categoryId,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.rating = 4.6,
    this.reviewCount = '9K+',
    this.badgeText = 'Craveworthy',
    this.badgeType = 'peach',
    this.calories = '124 Kcal',
    this.prepTime = '8-10 min',
    this.sizes = const ['380g', '480g', '560g'],
    this.selectedSize = '480g',
    this.isAvailable = true,
    this.isFavorite = false,
  });

  DishModel copyWith({
    String? id,
    String? restaurantId,
    String? restaurantName,
    String? categoryId,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    double? rating,
    String? reviewCount,
    String? badgeText,
    String? badgeType,
    String? calories,
    String? prepTime,
    List<String>? sizes,
    String? selectedSize,
    bool? isAvailable,
    bool? isFavorite,
  }) {
    return DishModel(
      id: id ?? this.id,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      badgeText: badgeText ?? this.badgeText,
      badgeType: badgeType ?? this.badgeType,
      calories: calories ?? this.calories,
      prepTime: prepTime ?? this.prepTime,
      sizes: sizes ?? this.sizes,
      selectedSize: selectedSize ?? this.selectedSize,
      isAvailable: isAvailable ?? this.isAvailable,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
