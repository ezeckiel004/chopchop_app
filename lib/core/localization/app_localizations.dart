import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('fr'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'fr': {
      // General
      'app_title': 'ChopChop',
      'tagline': 'Livraison Rapide de Plats & Épicerie',
      'explore': 'Explorer',
      'search_hint': 'Rechercher plats, restaurants...',
      'cart': 'Panier',
      'orders': 'Commandes',
      'profile': 'Profil',
      'settings': 'Paramètres',
      'dark_mode': 'Mode Sombre',
      'light_mode': 'Mode Clair',
      'dark_mode_enabled': 'Mode Sombre Activé',
      'light_mode_enabled': 'Mode Clair Activé',
      'language': 'Langue',
      'french': 'Français',
      'english': 'English',
      'login': 'Connexion',
      'logout': 'Déconnexion',
      'switch_role': 'Changer d\'espace de rôle',
      'restaurant_space': 'Espace Restaurant',
      'driver_space': 'Espace Livreur',
      'client_space': 'Espace Client',
      'deliver_now': 'Livrer maintenant',
      'order_now': 'Commander',
      'view_menu': 'Voir le menu',
      'total': 'Total',
      'cancel': 'Annuler',
      'confirm': 'Confirmer',
      'save': 'Enregistrer',
      'categories': 'Catégories',
      'popular_dishes': 'Plats Populaires',
      'recommended_restaurants': 'Restaurants Recommandés',
      'recommended_for_you': 'Recommandé pour vous',
      'popular_restaurants': 'Restaurants Populaires',
      'table_reservation': 'Réserver une table',
      'book_table': 'Réserver',
      'see_all': 'Voir tout',
      'deliver_to': 'LIVRER À',
      'what_to_eat': 'Qu\'aimeriez-vous manger ?',

      // Navigation Bar
      'nav_home': 'Accueil',
      'nav_explore': 'Explorer',
      'nav_cart': 'Panier',
      'nav_orders': 'Commandes',
      'nav_profile': 'Profil',
      'nav_kitchen': 'Cuisine',
      'nav_menu': 'Menu',
      'nav_reservations': 'Tables',
      'nav_finances': 'Finances',
      'nav_more': 'Plus',
      'nav_missions': 'Missions',
      'nav_map': 'Carte GPS',
      'nav_wallet': 'Gains & Cash',
      'nav_stats': 'Stats',

      // Profile Screen
      'my_profile': 'Mon Profil',
      'loyalty_points': 'ChopPoints Fidélité',
      'loyalty_level': 'Niveau Gourmet',
      'loyalty_progress': 'Plus que 80 points pour un plat offert !',
      'manager_role': 'Restaurateur',
      'driver_role': 'Livreur',
      'client_role': 'Client',
      'my_reservations': 'Mes Réservations de table',
      'saved_addresses': 'Mes Adresses enregistrées',
      'referral_code': 'Code de parrainage',
      'notifications': 'Notifications',
      'help_support': 'Centre d\'aide & Support',
      'appearance_and_language': 'Apparence & Langue',
      'app_language': 'Langue de l\'application',

      // Cart & Checkout
      'cart_title': 'Mon Panier',
      'empty_cart': 'Votre panier est vide',
      'empty_cart_msg': 'Parcourez nos délicieux plats pour commencer',
      'checkout': 'Passer la commande',
      'subtotal': 'Sous-total',
      'delivery_fee': 'Frais de livraison',
      'discount': 'Réduction promo',
      'promo_code': 'Code promo',
      'apply': 'Appliquer',
      'item_added': 'ajouté au panier !',

      // Orders
      'orders_title': 'Mes Commandes',
      'active_orders': 'En cours',
      'past_orders': 'Historique',
      'order_track': 'Suivre la livraison',
      'order_details': 'Détails de commande',

      // Restaurant Dashboard
      'restaurant_dashboard': 'Tableau de bord Restaurant',
      'orders_in_prep': 'En préparation',
      'orders_ready': 'Prêtes à livrer',
      'manage_menu': 'Gestion du Menu',
      'restaurant_stats': 'Statistiques de vente',

      // Driver
      'driver_dashboard': 'Espace Livreur',
      'available_missions': 'Missions disponibles',
      'accept_mission': 'Accepter la course',
      'completed_missions': 'Courses terminées',
      'earnings': 'Gains du jour',
    },
    'en': {
      // General
      'app_title': 'ChopChop',
      'tagline': 'Fast Food & Grocery Delivery',
      'explore': 'Explore',
      'search_hint': 'Search dishes, restaurants...',
      'cart': 'Cart',
      'orders': 'Orders',
      'profile': 'Profile',
      'settings': 'Settings',
      'dark_mode': 'Dark Mode',
      'light_mode': 'Light Mode',
      'dark_mode_enabled': 'Dark Mode Enabled',
      'light_mode_enabled': 'Light Mode Enabled',
      'language': 'Language',
      'french': 'French',
      'english': 'English',
      'login': 'Login',
      'logout': 'Logout',
      'switch_role': 'Switch Role Space',
      'restaurant_space': 'Restaurant Space',
      'driver_space': 'Driver Space',
      'client_space': 'Customer Space',
      'deliver_now': 'Deliver now',
      'order_now': 'Order now',
      'view_menu': 'View menu',
      'total': 'Total',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'save': 'Save',
      'categories': 'Categories',
      'popular_dishes': 'Popular Dishes',
      'recommended_restaurants': 'Recommended Restaurants',
      'recommended_for_you': 'Recommended For You',
      'popular_restaurants': 'Popular Restaurants',
      'table_reservation': 'Book a Table',
      'book_table': 'Book Table',
      'see_all': 'See all',
      'deliver_to': 'DELIVER TO',
      'what_to_eat': 'What would you like to eat?',

      // Navigation Bar
      'nav_home': 'Home',
      'nav_explore': 'Explore',
      'nav_cart': 'Cart',
      'nav_orders': 'Orders',
      'nav_profile': 'Profile',
      'nav_kitchen': 'Kitchen',
      'nav_menu': 'Menu',
      'nav_reservations': 'Tables',
      'nav_finances': 'Finances',
      'nav_more': 'More',
      'nav_missions': 'Missions',
      'nav_map': 'GPS Map',
      'nav_wallet': 'Earnings & Cash',
      'nav_stats': 'Stats',

      // Profile Screen
      'my_profile': 'My Profile',
      'loyalty_points': 'ChopPoints Loyalty',
      'loyalty_level': 'Gourmet Level',
      'loyalty_progress': '80 more points for a free dish!',
      'manager_role': 'Restaurant',
      'driver_role': 'Driver',
      'client_role': 'Customer',
      'my_reservations': 'My Table Reservations',
      'saved_addresses': 'My Saved Addresses',
      'referral_code': 'Referral Code',
      'notifications': 'Notifications',
      'help_support': 'Help & Support Center',
      'appearance_and_language': 'Appearance & Language',
      'app_language': 'App Language',

      // Cart & Checkout
      'cart_title': 'My Cart',
      'empty_cart': 'Your cart is empty',
      'empty_cart_msg': 'Browse our delicious menu to get started',
      'checkout': 'Checkout',
      'subtotal': 'Subtotal',
      'delivery_fee': 'Delivery fee',
      'discount': 'Promo discount',
      'promo_code': 'Promo code',
      'apply': 'Apply',
      'item_added': 'added to cart!',

      // Orders
      'orders_title': 'My Orders',
      'active_orders': 'Active',
      'past_orders': 'History',
      'order_track': 'Track Delivery',
      'order_details': 'Order Details',

      // Restaurant Dashboard
      'restaurant_dashboard': 'Restaurant Dashboard',
      'orders_in_prep': 'Preparing',
      'orders_ready': 'Ready for pickup',
      'manage_menu': 'Menu Management',
      'restaurant_stats': 'Sales Analytics',

      // Driver
      'driver_dashboard': 'Driver Space',
      'available_missions': 'Available Missions',
      'accept_mission': 'Accept Delivery',
      'completed_missions': 'Completed Rides',
      'earnings': 'Today\'s Earnings',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['fr']?[key] ??
        key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['fr', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

extension TranslateX on BuildContext {
  String tr(String key) => AppLocalizations.of(this).translate(key);
}
