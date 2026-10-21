import 'models/category_model.dart';
import 'models/dish_model.dart';
import 'models/restaurant_model.dart';
import 'models/user_model.dart';
import 'models/cart_item_model.dart';
import 'models/order_model.dart';
import 'models/delivery_model.dart';
import 'models/reservation_model.dart';
import 'models/promo_code_model.dart';
import 'models/chat_message_model.dart';

class MockData {
  // Current Logged User
  static UserModel currentUser = const UserModel(
    id: 'user_1',
    name: 'Amadou Diallo',
    phone: '+225 07 00 11 22 33',
    email: 'amadou.diallo@chopchop.africa',
    role: UserRole.client,
    avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=200&q=80',
    loyaltyPoints: 340,
    restaurantId: 'rest_1',
  );

  // Categories matching mq1.png
  static final List<CategoryModel> categories = [
    const CategoryModel(
      id: 'cat_all',
      name: 'Tous',
      icon: '🍽️',
      imageUrl: 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=150&q=80',
    ),
    const CategoryModel(
      id: 'cat_fastfood',
      name: 'Fast Food',
      icon: '🍔',
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=150&q=80',
    ),
    const CategoryModel(
      id: 'cat_breakfast',
      name: 'Breakfast',
      icon: '🥞',
      imageUrl: 'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=150&q=80',
    ),
    const CategoryModel(
      id: 'cat_seafood',
      name: 'Sea Food',
      icon: '🦀',
      imageUrl: 'https://images.unsplash.com/photo-1565680018434-b513d5e5fd47?auto=format&fit=crop&w=150&q=80',
    ),
    const CategoryModel(
      id: 'cat_african',
      name: 'Africain',
      icon: '🍲',
      imageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=150&q=80',
    ),
    const CategoryModel(
      id: 'cat_dessert',
      name: 'Desserts',
      icon: '🍰',
      imageUrl: 'https://images.unsplash.com/photo-1551024709-8f23befc6f87?auto=format&fit=crop&w=150&q=80',
    ),
    const CategoryModel(
      id: 'cat_drinks',
      name: 'Boissons',
      icon: '🍹',
      imageUrl: 'https://images.unsplash.com/photo-1613478223719-2ab802602423?auto=format&fit=crop&w=150&q=80',
    ),
  ];

  // Dishes matching mq1.png screenshots exactly
  static final List<DishModel> dishes = [
    const DishModel(
      id: 'dish_1',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      categoryId: 'cat_fastfood',
      name: 'hamburger with juicy beef burg...',
      description: 'Pain brioché toasté, steak de bœuf juteux assaisonné, cheddar fondant, sauce secrète du chef et frites dorées.',
      price: 3200.0,
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80',
      rating: 4.6,
      reviewCount: '9K+',
      badgeText: 'Craveworthy',
      badgeType: 'peach',
      calories: '420 Kcal',
      prepTime: '10-15 min',
      sizes: ['380g', '480g', '560g'],
      selectedSize: '480g',
    ),
    const DishModel(
      id: 'dish_2',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      categoryId: 'cat_breakfast',
      name: 'Bowl of healthy fresh fruit salad',
      description: 'Mélange rafraîchissant de mangue, fraises, ananas mûrs, kiwi et graines de chia arrosé d’un filet de miel floral.',
      price: 2200.0,
      imageUrl: 'https://images.unsplash.com/photo-1519996529931-28324d5a630e?auto=format&fit=crop&w=600&q=80',
      rating: 4.6,
      reviewCount: '9K+',
      badgeText: 'Refreshing',
      badgeType: 'mint',
      calories: '110 Kcal',
      prepTime: '5-8 min',
      sizes: ['300g', '450g'],
      selectedSize: '450g',
    ),
    const DishModel(
      id: 'dish_3',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      categoryId: 'cat_seafood',
      name: 'Spicy Fried Tubtim Fish Salad, Spicy...',
      description: 'Filet de poisson croustillant aux herbes thaï, piments doux, citron vert et sauce caramélisée épicée.',
      price: 4300.0,
      imageUrl: 'https://images.unsplash.com/photo-1534422298391-e4f8c172dddb?auto=format&fit=crop&w=600&q=80',
      rating: 4.6,
      reviewCount: '9K+',
      badgeText: 'FieryTubtim',
      badgeType: 'fiery',
      calories: '280 Kcal',
      prepTime: '15-20 min',
      sizes: ['400g', '520g'],
      selectedSize: '520g',
    ),
    const DishModel(
      id: 'dish_4',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      categoryId: 'cat_dessert',
      name: 'Tropical Paradise Sweets Platter',
      description: 'Dégustation sucrée gourmande avec beignets dorés, coulis de fruits de la passion et chantilly vanille.',
      price: 1800.0,
      imageUrl: 'https://images.unsplash.com/photo-1551024709-8f23befc6f87?auto=format&fit=crop&w=600&q=80',
      rating: 4.6,
      reviewCount: '9K+',
      badgeText: 'Sweets',
      badgeType: 'sweets',
      calories: '240 Kcal',
      prepTime: '5-10 min',
      sizes: ['250g', '380g'],
      selectedSize: '380g',
    ),
    const DishModel(
      id: 'dish_5',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      categoryId: 'cat_fastfood',
      name: 'Crispy Delight Platter',
      description: 'This delicious Fast Food Platter is a perfect combo of crispy fries, juicy burgers, fried chicken, and fresh garnishes, offering a treat for every craving!',
      price: 4800.0,
      imageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=600&q=80',
      rating: 4.6,
      reviewCount: '9k+',
      badgeText: 'Chef Pick',
      badgeType: 'peach',
      calories: '124 Kcal',
      prepTime: '8-10 min',
      sizes: ['380g', '480g', '560g'],
      selectedSize: '480g',
    ),
    const DishModel(
      id: 'dish_6',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      categoryId: 'cat_seafood',
      name: 'Prepared Crab',
      description: 'Crabe frais sélectionné du jour, sauté à l’ail confit, épices douces et herbes fraîches du marché.',
      price: 3045.0,
      imageUrl: 'https://images.unsplash.com/photo-1565680018434-b513d5e5fd47?auto=format&fit=crop&w=600&q=80',
      rating: 4.8,
      reviewCount: '12K+',
      badgeText: 'Gourmet',
      badgeType: 'fiery',
      calories: '210 Kcal',
      prepTime: '12-15 min',
      sizes: ['350g', '500g'],
      selectedSize: '500g',
    ),
    const DishModel(
      id: 'dish_7',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      categoryId: 'cat_fastfood',
      name: 'Chicken Kebab',
      description: 'Brochettes de poulet grillées au feu de bois, marinées au yaourt et épices orientales, servies avec sauce blanche.',
      price: 3045.0,
      imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80',
      rating: 4.9,
      reviewCount: '8K+',
      badgeText: 'Best Seller',
      badgeType: 'peach',
      calories: '310 Kcal',
      prepTime: '10-12 min',
      sizes: ['300g', '450g'],
      selectedSize: '450g',
    ),
    const DishModel(
      id: 'dish_8',
      restaurantId: 'rest_2',
      restaurantName: 'Chez Tantie Awa',
      categoryId: 'cat_african',
      name: 'Alloco & Poulet Braisé Doré',
      description: 'Bananes plantains frites bien mûres accompagnées d’un demi poulet fermier braisé et piment rouge assaisonné.',
      price: 3500.0,
      imageUrl: 'https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?auto=format&fit=crop&w=600&q=80',
      rating: 4.9,
      reviewCount: '15K+',
      badgeText: 'Classique',
      badgeType: 'fiery',
      calories: '490 Kcal',
      prepTime: '15 min',
      sizes: ['Moyen', 'Grand'],
      selectedSize: 'Grand',
    ),
  ];

  // Restaurants
  static final List<RestaurantModel> restaurants = [
    RestaurantModel(
      id: 'rest_1',
      name: 'Ramen Yamadaya & Grill',
      description: 'Le temple des saveurs réconfortantes, spécialités fusion et street-food gourmande.',
      logoUrl: 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=200&q=80',
      coverUrl: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1200&q=80',
      address: 'Rue des Jardins, Cocody Deux Plateaux',
      city: 'Abidjan',
      phone: '+225 07 11 22 33 44',
      rating: 4.8,
      reviewCount: '1.2K avis',
      deliveryTime: '20-30 min',
      deliveryFee: 1000.0,
      speciality: 'Asian Fusion & Burgers',
      templateId: 'modern-bistro',
      dishes: dishes.where((d) => d.restaurantId == 'rest_1').toList(),
    ),
    RestaurantModel(
      id: 'rest_2',
      name: 'Chez Tantie Awa',
      description: 'Le meilleur de la gastronomie ivoirienne et ouest-africaine dans un cadre convivial.',
      logoUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=200&q=80',
      coverUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=1200&q=80',
      address: 'Boulevard de Marseille, Zone 4',
      city: 'Abidjan',
      phone: '+225 05 55 66 77 88',
      rating: 4.9,
      reviewCount: '3.4K avis',
      deliveryTime: '25-35 min',
      deliveryFee: 1200.0,
      speciality: 'Cuisine Africaine & Grillades',
      templateId: 'street-bold',
      dishes: dishes.where((d) => d.restaurantId == 'rest_2').toList(),
    ),
  ];

  // Initial Mock Cart matching mq1.png screen 3
  static final List<CartItemModel> initialCart = [
    CartItemModel(
      dish: dishes[5], // Prepared Crab
      quantity: 1,
      selectedSize: '500g',
      distance: '1 Km',
    ),
    CartItemModel(
      dish: dishes[6], // Chicken Kebab
      quantity: 1,
      selectedSize: '450g',
      distance: '2 Km',
    ),
  ];

  // Mock Active & Past Orders
  static final List<OrderModel> mockOrders = [
    OrderModel(
      id: 'CMD-8492',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      customerName: 'Amadou Diallo',
      customerPhone: '+225 07 00 11 22 33',
      deliveryAddress: 'Résidence Palmier, Cocody, Abidjan',
      items: [
        CartItemModel(dish: dishes[0], quantity: 2),
        CartItemModel(dish: dishes[1], quantity: 1),
      ],
      subtotal: 8600.0,
      deliveryFee: 1000.0,
      tax: 0.0,
      discount: 0.0,
      total: 9600.0,
      status: OrderStatus.onTheWay,
      type: OrderType.delivery,
      paymentMethod: PaymentMethod.cash,
      isCashPaid: false, // En attente d'encaissement par le livreur !
      isCashSettledToRestaurant: false,
      createdAt: DateTime.now().subtract(const Duration(minutes: 24)),
    ),
    OrderModel(
      id: 'CMD-7310',
      restaurantId: 'rest_2',
      restaurantName: 'Chez Tantie Awa',
      customerName: 'Aïcha Koné',
      customerPhone: '+225 05 12 34 56 78',
      deliveryAddress: 'Plateau, Immeuble Horizon',
      items: [
        CartItemModel(dish: dishes[7], quantity: 1),
      ],
      subtotal: 3500.0,
      deliveryFee: 1000.0,
      tax: 0.0,
      discount: 500.0,
      total: 4000.0,
      status: OrderStatus.delivered,
      type: OrderType.delivery,
      paymentMethod: PaymentMethod.wave,
      isCashPaid: true,
      isCashSettledToRestaurant: true,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  // Driver Missions
  static final List<DeliveryMissionModel> mockMissions = [
    DeliveryMissionModel(
      id: 'MIS-102',
      order: mockOrders[0],
      step: DeliveryStep.headingToCustomer,
      pickupAddress: 'Ramen Yamadaya, Rue des Jardins',
      dropoffAddress: 'Résidence Palmier, Cocody',
      distanceKm: 2.1,
      driverEarnings: 1000.0, // Revenu net du livreur
      dishAmountToReturn: 8600.0, // Montant exact du mets à restituer au restaurant
      isCashReceivedFromCustomer: false,
      isCashReturnedToRestaurant: false,
    ),
  ];

  // Reservations
  static final List<ReservationModel> mockReservations = [
    ReservationModel(
      id: 'RES-01',
      restaurantId: 'rest_1',
      restaurantName: 'Ramen Yamadaya',
      customerName: 'Amadou Diallo',
      customerPhone: '+225 07 00 11 22 33',
      date: DateTime.now().add(const Duration(days: 1)),
      time: '20:00',
      partySize: 4,
      specialRequests: 'Table en terrasse près de la fontaine si possible.',
      status: ReservationStatus.confirmed,
    ),
  ];

  // Promo Codes
  static const List<PromoCodeModel> promoCodes = [
    PromoCodeModel(code: 'CHOP10', discountPercent: 10, description: '10% sur toute la commande'),
    PromoCodeModel(code: 'FOODIE20', discountPercent: 20, description: '20% de bienvenue'),
    PromoCodeModel(code: 'WAVE', discountPercent: 15, description: '15% de réduction paiement Wave'),
  ];

  // Chat Messages
  static final List<ChatMessageModel> mockChat = [
    ChatMessageModel(
      id: 'm1',
      senderId: 'rest_1',
      senderName: 'Ramen Yamadaya',
      text: 'Bonjour Amadou ! Votre commande CMD-8492 est prête et confiée au livreur Moussa 🛵',
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      isFromCustomer: false,
    ),
    ChatMessageModel(
      id: 'm2',
      senderId: 'user_1',
      senderName: 'Amadou Diallo',
      text: 'Parfait merci ! Pouvez-vous ajouter un peu de sauce pimentée s’il vous plaît ?',
      timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
      isFromCustomer: true,
    ),
    ChatMessageModel(
      id: 'm3',
      senderId: 'rest_1',
      senderName: 'Ramen Yamadaya',
      text: 'C’est noté avec grand plaisir ! Le livreur arrive dans environ 12 minutes.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 6)),
      isFromCustomer: false,
    ),
  ];
}
