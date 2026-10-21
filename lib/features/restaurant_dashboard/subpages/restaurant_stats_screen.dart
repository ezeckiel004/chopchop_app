import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';

class RestaurantStatsScreen extends StatefulWidget {
  const RestaurantStatsScreen({super.key});

  @override
  State<RestaurantStatsScreen> createState() => _RestaurantStatsScreenState();
}

class _RestaurantStatsScreenState extends State<RestaurantStatsScreen> {
  int _selectedPeriod = 0; // 0: 7 jours, 1: Ce mois, 2: Cette année

  final List<Map<String, dynamic>> _weeklyData = [
    {'day': 'Lun', 'amount': 95000, 'pct': 0.65},
    {'day': 'Mar', 'amount': 110000, 'pct': 0.75},
    {'day': 'Mer', 'amount': 85000, 'pct': 0.58},
    {'day': 'Jeu', 'amount': 130000, 'pct': 0.88},
    {'day': 'Ven', 'amount': 148000, 'pct': 1.00},
    {'day': 'Sam', 'amount': 142500, 'pct': 0.96},
    {'day': 'Dim', 'amount': 120000, 'pct': 0.81},
  ];

  final List<Map<String, dynamic>> _topDishes = [
    {'name': 'Thiéboudienne Penda Mbaye', 'orders': 142, 'revenue': 497000, 'share': '32%'},
    {'name': 'Yassa Poulet Braisé', 'orders': 118, 'revenue': 377600, 'share': '25%'},
    {'name': 'Mafé Bœuf Fondant', 'orders': 84, 'revenue': 294000, 'share': '19%'},
    {'name': 'Pastels Poisson & Sauce Tomate', 'orders': 76, 'revenue': 114000, 'share': '14%'},
    {'name': 'Jus de Bissap Maison Menthe', 'orders': 62, 'revenue': 62000, 'share': '10%'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ScaleTap(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.textPrimary),
            ),
          ),
        ),
        title: Text(
          'Statistiques & Performances',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Period selector
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  _buildPeriodPill(0, '7 Derniers Jours'),
                  _buildPeriodPill(1, 'Ce Mois-ci'),
                  _buildPeriodPill(2, 'Cette Année'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Top Revenue Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF5C4D), Color(0xFFFF7E67)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Chiffre d\'Affaires',
                        style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '+18.4% vs sem. passée',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '830 500 FCFA',
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildBannerSubStat('Commandes', '186 cmds'),
                      const SizedBox(width: 20),
                      _buildBannerSubStat('Panier Moyen', '4 465 FCFA'),
                      const SizedBox(width: 20),
                      _buildBannerSubStat('Satisfaction', '★ 4.8 / 5'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Weekly Sales Graph
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Ventes quotidiennes (FCFA)',
                        style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'Pic : Vendredi',
                        style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: _weeklyData.map((d) {
                      final double height = 140 * (d['pct'] as double);
                      final bool isMax = d['pct'] == 1.0;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${((d['amount'] as int) / 1000).toStringAsFixed(0)}k',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: isMax ? FontWeight.w700 : FontWeight.w500,
                              color: isMax ? AppColors.primary : AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: 22,
                            height: height,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: isMax
                                    ? [const Color(0xFFFF5C4D), const Color(0xFFFF8A7A)]
                                    : [const Color(0xFFE2E8F0), const Color(0xFFCBD5E1)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            d['day'] as String,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: isMax ? FontWeight.w700 : FontWeight.w500,
                              color: isMax ? AppColors.primary : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Channels breakdown
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Répartition par Canal de Vente',
                    style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 14),
                  _buildChannelBar('Livraison à domicile (ChopChop)', 0.68, '68%', AppColors.primary),
                  const SizedBox(height: 10),
                  _buildChannelBar('À Emporter / Click & Collect', 0.20, '20%', const Color(0xFF0984E3)),
                  const SizedBox(height: 10),
                  _buildChannelBar('Sur place (Tables & QR)', 0.12, '12%', const Color(0xFF00B894)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Top Dishes list
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Top 5 des Plats les Plus Commandés',
                    style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  ..._topDishes.map((dish) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${_topDishes.indexOf(dish) + 1}',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  dish['name'] as String,
                                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  '${dish['orders']} commandes • ${dish['share']}',
                                  style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            Formatters.formatFCFA((dish['revenue'] as int).toDouble()),
                            style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodPill(int index, String label) {
    final isSelected = _selectedPeriod == index;
    return Expanded(
      child: ScaleTap(
        onTap: () => setState(() => _selectedPeriod = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBannerSubStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
        Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.white70)),
      ],
    );
  }

  Widget _buildChannelBar(String label, double pct, String pctText, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500)),
            Text(pctText, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: pct,
            minHeight: 7,
            backgroundColor: Colors.grey.shade100,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
