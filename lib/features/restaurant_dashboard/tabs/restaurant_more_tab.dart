import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../blocs/auth/auth_bloc.dart';
import '../../../blocs/auth/auth_event.dart';
import '../../../blocs/restaurant/restaurant_bloc.dart';
import '../../../blocs/restaurant/restaurant_state.dart';
import '../../../core/animations/page_transitions.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/user_model.dart';
import '../../auth/login_screen.dart';
import '../../chat/chat_screen.dart';
import '../../home/main_navigation_shell.dart';
import '../restaurant_templates_screen.dart';
import '../subpages/restaurant_establishments_screen.dart';
import '../subpages/restaurant_faq_screen.dart';
import '../subpages/restaurant_history_screen.dart';
import '../subpages/restaurant_loyalty_screen.dart';
import '../subpages/restaurant_moderation_screen.dart';
import '../subpages/restaurant_notifications_screen.dart';
import '../subpages/restaurant_posts_screen.dart';
import '../subpages/restaurant_promotions_screen.dart';
import '../subpages/restaurant_referral_screen.dart';
import '../subpages/restaurant_settings_screen.dart';
import '../subpages/restaurant_stats_screen.dart';
import '../subpages/restaurant_subscription_screen.dart';
import '../subpages/restaurant_team_screen.dart';

class RestaurantMoreTab extends StatelessWidget {
  final bool isManager;

  const RestaurantMoreTab({super.key, this.isManager = true});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RestaurantBloc, RestaurantState>(
      builder: (context, restState) {
        final restaurant = restState.currentRestaurant;
        final name = restaurant?.name ?? 'Le Dakar Gourmand';
        final address = restaurant?.address ?? 'Plateau, Dakar';

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Restaurant Hero Header Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.network(
                          restaurant?.logoUrl ??
                              'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=200&auto=format&fit=crop&q=80',
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 64,
                            height: 64,
                            color: AppColors.primaryLight,
                            child: const Icon(Icons.restaurant, color: AppColors.primary),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              address,
                              style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: restState.isOpen ? Colors.green.shade50 : Colors.red.shade50,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    restState.isOpen ? 'Ouvert au public' : 'Fermé temporairement',
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: restState.isOpen ? Colors.green.shade700 : Colors.red.shade700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryLight,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    isManager ? 'Gérant' : 'Staff Cuisine',
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // 1. ACTIVITÉ & VENTES
                _buildSectionHeader('Activité & Ventes'),
                const SizedBox(height: 10),
                _buildModuleGrid(
                  context,
                  children: [
                    _buildModuleTile(
                      title: 'Statistiques & Ventes',
                      subtitle: 'Revenus, pics, tops plats',
                      icon: Icons.insights_rounded,
                      color: const Color(0xFF0984E3),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantStatsScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Historique Commandes',
                      subtitle: 'Filtres date, tickets caisse',
                      icon: Icons.receipt_long_rounded,
                      color: const Color(0xFF2C3E50),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantHistoryScreen())),
                    ),
                    _buildModuleTile(
                      title: '4 Templates Vitrine',
                      subtitle: 'Bistrot, Luxe, Pop, Épuré',
                      icon: Icons.palette_rounded,
                      color: const Color(0xFFFF5C4D),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantTemplatesScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Mes Établissements',
                      subtitle: 'Succursales & QR tables',
                      icon: Icons.store_mall_directory_rounded,
                      color: const Color(0xFF8E44AD),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantEstablishmentsScreen())),
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                // 2. MARKETING & EXPANSION
                _buildSectionHeader('Marketing & Fidélisation'),
                const SizedBox(height: 10),
                _buildModuleGrid(
                  context,
                  children: [
                    _buildModuleTile(
                      title: 'Publications & Feed',
                      subtitle: 'Annonces, plats du jour',
                      icon: Icons.feed_rounded,
                      color: const Color(0xFFE8181B),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantPostsScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Programme Fidélité',
                      subtitle: 'ChopPoints & Récompenses',
                      icon: Icons.stars_rounded,
                      color: const Color(0xFFF39C12),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantLoyaltyScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Codes Promo',
                      subtitle: 'Remises & bons de réduction',
                      icon: Icons.local_offer_rounded,
                      color: const Color(0xFF00B894),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantPromotionsScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Parrainage B2B',
                      subtitle: 'Partager code & gains',
                      icon: Icons.share_rounded,
                      color: const Color(0xFF6C5CE7),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantReferralScreen())),
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                // 3. OPÉRATIONS & RELATIONS CLIENTS
                _buildSectionHeader('Équipe, Clients & Support'),
                const SizedBox(height: 10),
                _buildModuleGrid(
                  context,
                  children: [
                    _buildModuleTile(
                      title: 'Avis & Modération',
                      subtitle: 'Notes clients, réponses',
                      icon: Icons.rate_review_rounded,
                      color: const Color(0xFFE67E22),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantModerationScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Équipe & Staff',
                      subtitle: 'Cuisiniers, serveurs, rôles',
                      icon: Icons.people_alt_rounded,
                      color: const Color(0xFF16A085),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantTeamScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Chat Clients & Staff',
                      subtitle: 'Messagerie instantanée',
                      icon: Icons.chat_bubble_rounded,
                      color: const Color(0xFF00CEC9),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const ChatScreen(title: 'Chat Restaurant & Staff'))),
                    ),
                    _buildModuleTile(
                      title: 'FAQ & Assistance',
                      subtitle: 'Aide vitrine & Support',
                      icon: Icons.help_center_rounded,
                      color: const Color(0xFF4A69BD),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantFaqScreen())),
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                // 4. PARAMÈTRES & COMPTE
                _buildSectionHeader('Configuration & Forfait'),
                const SizedBox(height: 10),
                _buildModuleGrid(
                  context,
                  children: [
                    _buildModuleTile(
                      title: 'Horaires & Pause',
                      subtitle: 'Préparation, emballage, tel',
                      icon: Icons.settings_suggest_rounded,
                      color: const Color(0xFFE17055),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantSettingsScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Abonnement & Factures',
                      subtitle: 'Plan SaaS, factures Mobile Money',
                      icon: Icons.credit_card_rounded,
                      color: const Color(0xFF27AE60),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantSubscriptionScreen())),
                    ),
                    _buildModuleTile(
                      title: 'Notifications Pro',
                      subtitle: 'Alertes commandes & système',
                      icon: Icons.notifications_active_rounded,
                      color: const Color(0xFFE84393),
                      onTap: () => Navigator.push(context, FadeSlidePageRoute(page: const RestaurantNotificationsScreen())),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Switch Role & Logout Actions
                _buildSectionHeader('Compte & Rôles'),
                const SizedBox(height: 12),

                ScaleTap(
                  onTap: () {
                    context.read<AuthBloc>().add(SwitchRole(UserRole.client));
                    Navigator.pushAndRemoveUntil(
                      context,
                      FadeSlidePageRoute(page: const MainNavigationShell()),
                      (r) => false,
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person_outline_rounded, color: AppColors.primary, size: 20),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Passer en Mode Client',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                'Commander des plats et explorer d\'autres restaurants',
                                style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textSecondary),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                ScaleTap(
                  onTap: () {
                    context.read<AuthBloc>().add(LogoutEvent());
                    Navigator.pushAndRemoveUntil(
                      context,
                      FadeSlidePageRoute(page: const LoginScreen()),
                      (r) => false,
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.logout_rounded, color: Colors.red, size: 20),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            'Déconnexion du Restaurant',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 15,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildModuleGrid(BuildContext context, {required List<Widget> children}) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.25,
      children: children,
    );
  }

  Widget _buildModuleTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ScaleTap(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 10.5,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
