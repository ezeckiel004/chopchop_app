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
import '../subpages/restaurant_promotions_screen.dart';
import '../subpages/restaurant_settings_screen.dart';
import '../subpages/restaurant_stats_screen.dart';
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
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    name,
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimary,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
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
                const SizedBox(height: 20),

                Text(
                  'Modules de Gestion du Restaurant',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),

                // Grid of Modules
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.25,
                  children: [
                    _buildModuleTile(
                      title: 'Statistiques & Ventes',
                      subtitle: 'Revenus, pics, tops plats',
                      icon: Icons.insights_rounded,
                      color: const Color(0xFF0984E3),
                      onTap: () {
                        Navigator.push(
                          context,
                          FadeSlidePageRoute(page: const RestaurantStatsScreen()),
                        );
                      },
                    ),
                    _buildModuleTile(
                      title: 'Équipe & Staff',
                      subtitle: 'Cuisiniers, serveurs, rôles',
                      icon: Icons.people_alt_rounded,
                      color: const Color(0xFF6C5CE7),
                      onTap: () {
                        Navigator.push(
                          context,
                          FadeSlidePageRoute(page: const RestaurantTeamScreen()),
                        );
                      },
                    ),
                    _buildModuleTile(
                      title: '4 Templates Vitrine',
                      subtitle: 'Bistrot, Luxe, Pop, Épuré',
                      icon: Icons.palette_rounded,
                      color: const Color(0xFFFF5C4D),
                      onTap: () {
                        Navigator.push(
                          context,
                          FadeSlidePageRoute(page: const RestaurantTemplatesScreen()),
                        );
                      },
                    ),
                    _buildModuleTile(
                      title: 'Codes Promo',
                      subtitle: 'Réductions et offres',
                      icon: Icons.local_offer_rounded,
                      color: const Color(0xFF00B894),
                      onTap: () {
                        Navigator.push(
                          context,
                          FadeSlidePageRoute(page: const RestaurantPromotionsScreen()),
                        );
                      },
                    ),
                    _buildModuleTile(
                      title: 'Horaires & Infos',
                      subtitle: 'Préparation, pause, ouvertures',
                      icon: Icons.settings_suggest_rounded,
                      color: const Color(0xFFE17055),
                      onTap: () {
                        Navigator.push(
                          context,
                          FadeSlidePageRoute(page: const RestaurantSettingsScreen()),
                        );
                      },
                    ),
                    _buildModuleTile(
                      title: 'Chat & Support',
                      subtitle: 'Messages clients & livreurs',
                      icon: Icons.chat_bubble_rounded,
                      color: const Color(0xFF00CEC9),
                      onTap: () {
                        Navigator.push(
                          context,
                          FadeSlidePageRoute(page: const ChatScreen(title: 'Chat Restaurant & Staff')),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Switch Role & Logout Actions
                Text(
                  'Compte & Navigation',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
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
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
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
                          child: const Icon(Icons.swap_horiz_rounded, color: AppColors.primary, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Basculer en Mode Client',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                'Commander des repas sur l\'application ChopChop',
                                style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textMuted),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                ScaleTap(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        title: Text('Déconnexion', style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
                        content: Text(
                          'Êtes-vous sûr de vouloir vous déconnecter de l\'espace restaurant ?',
                          style: GoogleFonts.poppins(fontSize: 13),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: Text('Annuler', style: GoogleFonts.poppins(color: AppColors.textSecondary)),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () {
                              Navigator.pop(ctx);
                              context.read<AuthBloc>().add(LogoutEvent());
                              Navigator.pushAndRemoveUntil(
                                context,
                                FadeSlidePageRoute(page: const LoginScreen()),
                                (r) => false,
                              );
                            },
                            child: Text('Déconnecter', style: GoogleFonts.poppins(color: Colors.white)),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.logout_rounded, color: Colors.red.shade700, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Déconnexion',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.red.shade700,
                                ),
                              ),
                              Text(
                                'Quitter la session de travail actuelle',
                                style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textMuted),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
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
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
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
