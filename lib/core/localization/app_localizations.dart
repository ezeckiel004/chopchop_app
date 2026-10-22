import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('fr'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'fr': {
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
      'language': 'Langue',
      'french': 'Français',
      'english': 'English',
      'login': 'Connexion',
      'logout': 'Déconnexion',
      'switch_role': 'Changer d\'espace',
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
      'table_reservation': 'Réserver une table',
    },
    'en': {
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
      'language': 'Language',
      'french': 'French',
      'english': 'English',
      'login': 'Login',
      'logout': 'Logout',
      'switch_role': 'Switch Mode',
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
      'table_reservation': 'Book a Table',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['fr']?[key] ??
        key;
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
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
