import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_event.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/locale/locale_bloc.dart';
import '../../blocs/theme/theme_bloc.dart';
import '../../core/animations/page_transitions.dart';
import '../../core/animations/scale_tap.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/user_model.dart';
import '../auth/login_screen.dart';
import '../driver/driver_navigation_shell.dart';
import '../reservation/reservation_screen.dart';
import '../restaurant_dashboard/restaurant_navigation_shell.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = AppColors.card(context);
    final textColor = AppColors.text(context);
    final subtextColor = AppColors.subtext(context);
    final borderColor = AppColors.borderCol(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.tr('my_profile'),
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, authState) {
          final user = authState.user;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                // User Profile Header
                Center(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 86,
                            height: 86,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: AppColors.primary, width: 2.5),
                              image: DecorationImage(
                                image: NetworkImage(
                                  user?.avatarUrl ??
                                      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&auto=format&fit=crop&q=80',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.edit,
                                  size: 14, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        user?.name ?? 'Aissatou Diallo',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        user?.phone ?? '+221 77 123 45 67',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: subtextColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Loyalty Points Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF5C4D), Color(0xFFFF8B7D)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                const Icon(Icons.stars_rounded,
                                    color: Colors.white, size: 20),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    context.tr('loyalty_points'),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              context.tr('loyalty_level'),
                              style: GoogleFonts.poppins(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        '420 pts',
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        context.tr('loyalty_progress'),
                        style: GoogleFonts.poppins(
                          fontSize: 11.5,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Role Switcher Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isDark ? borderColor : AppColors.primary.withOpacity(0.3),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(isDark ? 0.25 : 0.04),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.swap_horiz_rounded,
                              color: AppColors.primary),
                          const SizedBox(width: 8),
                          Text(
                            context.tr('switch_role'),
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildRoleButton(
                            context: context,
                            title: context.tr('manager_role'),
                            icon: Icons.storefront_outlined,
                            onTap: () {
                              context
                                  .read<AuthBloc>()
                                  .add(SwitchRole(UserRole.manager));
                              Navigator.push(
                                context,
                                FadeSlidePageRoute(
                                    page: const RestaurantNavigationShell()),
                              );
                            },
                          ),
                          const SizedBox(width: 10),
                          _buildRoleButton(
                            context: context,
                            title: context.tr('driver_role'),
                            icon: Icons.delivery_dining_outlined,
                            onTap: () {
                              context
                                  .read<AuthBloc>()
                                  .add(SwitchRole(UserRole.driver));
                              Navigator.push(
                                context,
                                FadeSlidePageRoute(
                                    page: const DriverNavigationShell()),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Settings & Options list
                _buildMenuSection(
                  context: context,
                  items: [
                    _MenuItem(
                      icon: Icons.table_restaurant_outlined,
                      title: context.tr('my_reservations'),
                      onTap: () {
                        Navigator.push(
                          context,
                          FadeSlidePageRoute(page: const ReservationScreen()),
                        );
                      },
                    ),
                    _MenuItem(
                      icon: Icons.location_on_outlined,
                      title: context.tr('saved_addresses'),
                      subtitle: 'Dakar Plateau, Almadies, Ngor',
                      onTap: () {},
                    ),
                    _MenuItem(
                      icon: Icons.card_giftcard_outlined,
                      title: context.tr('referral_code'),
                      subtitle: 'Partagez votre code et gagnez 1 000 FCFA',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text(
                                  'Code CHOP221 copié dans le presse-papier !')),
                        );
                      },
                    ),
                    _MenuItem(
                      icon: Icons.notifications_none_rounded,
                      title: context.tr('notifications'),
                      onTap: () {},
                    ),
                    _MenuItem(
                      icon: Icons.help_outline_rounded,
                      title: context.tr('help_support'),
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Preferences: Dark Mode & Language
                BlocBuilder<ThemeBloc, ThemeState>(
                  builder: (context, themeState) {
                    return BlocBuilder<LocaleBloc, LocaleState>(
                      builder: (context, localeState) {
                        final isDarkMode = themeState.isDarkMode;
                        final isFrench = localeState.isFrench;

                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: borderColor),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withOpacity(isDark ? 0.25 : 0.04),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr('appearance_and_language'),
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: textColor,
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Dark Mode Toggle Row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: isDarkMode
                                              ? const Color(0xFF2C3E50)
                                              : const Color(0xFFFFF3CD),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          isDarkMode
                                              ? Icons.dark_mode_rounded
                                              : Icons.light_mode_rounded,
                                          color: isDarkMode
                                              ? Colors.amber
                                              : const Color(0xFFD68910),
                                          size: 18,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        isDarkMode
                                            ? context.tr('dark_mode_enabled')
                                            : context.tr('light_mode_enabled'),
                                        style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: textColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Switch(
                                    value: isDarkMode,
                                    onChanged: (_) {
                                      context
                                          .read<ThemeBloc>()
                                          .add(ToggleThemeEvent());
                                    },
                                    activeColor: AppColors.primary,
                                  ),
                                ],
                              ),
                              Divider(height: 16, color: borderColor),

                              // Language Toggle Row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.primary.withOpacity(0.2)
                                              : AppColors.primaryLight,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.language_rounded,
                                          color: AppColors.primary,
                                          size: 18,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        context.tr('app_language'),
                                        style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: textColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  ScaleTap(
                                    onTap: () {
                                      context
                                          .read<LocaleBloc>()
                                          .add(ToggleLocaleEvent());
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.primary.withOpacity(0.2)
                                            : AppColors.primaryLight,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: AppColors.primary.withOpacity(0.4),
                                        ),
                                      ),
                                      child: Text(
                                        isFrench ? '🇫🇷 Français' : '🇬🇧 English',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Logout button
                ScaleTap(
                  onTap: () {
                    context.read<AuthBloc>().add(Logout());
                    Navigator.pushAndRemoveUntil(
                      context,
                      FadeSlidePageRoute(page: const LoginScreen()),
                      (r) => false,
                    );
                  },
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.red.withOpacity(0.15)
                          : Colors.red.shade50,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: Colors.red.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.logout_rounded,
                            color: isDark ? Colors.red.shade300 : Colors.red.shade700,
                            size: 20),
                        const SizedBox(width: 8),
                        Text(
                          context.tr('logout'),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.red.shade300 : Colors.red.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRoleButton({
    required BuildContext context,
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: ScaleTap(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.primary.withOpacity(0.2)
                : AppColors.primaryLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.3),
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primary, size: 22),
              const SizedBox(height: 4),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuSection({
    required BuildContext context,
    required List<_MenuItem> items,
  }) {
    final cardColor = AppColors.card(context);
    final textColor = AppColors.text(context);
    final subtextColor = AppColors.subtext(context);
    final borderColor = AppColors.borderCol(context);
    final surfaceLight = AppColors.surfaceLight(context);

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(20),
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          children: items.map((item) {
            final isLast = items.indexOf(item) == items.length - 1;
            return Column(
              children: [
                ListTile(
                  onTap: item.onTap,
                  leading: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: surfaceLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child:
                        Icon(item.icon, color: AppColors.primary, size: 20),
                  ),
                  title: Text(
                    item.title,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  subtitle: item.subtitle != null
                      ? Text(
                          item.subtitle!,
                          style: GoogleFonts.poppins(
                              fontSize: 11, color: subtextColor),
                        )
                      : null,
                  trailing: Icon(Icons.chevron_right_rounded,
                      size: 20, color: subtextColor),
                ),
                if (!isLast)
                  Divider(
                      height: 1,
                      indent: 56,
                      endIndent: 20,
                      color: borderColor),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  _MenuItem({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });
}
