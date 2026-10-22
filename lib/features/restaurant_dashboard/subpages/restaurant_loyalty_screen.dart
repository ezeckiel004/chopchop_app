import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';

class RestaurantLoyaltyScreen extends StatefulWidget {
  const RestaurantLoyaltyScreen({super.key});

  @override
  State<RestaurantLoyaltyScreen> createState() => _RestaurantLoyaltyScreenState();
}

class _RestaurantLoyaltyScreenState extends State<RestaurantLoyaltyScreen> {
  bool _isActive = true;
  final TextEditingController _pointsPer1000Ctrl = TextEditingController(text: '10');
  final TextEditingController _thresholdCtrl = TextEditingController(text: '500');
  final TextEditingController _discountCtrl = TextEditingController(text: '2500');
  final TextEditingController _minOrderCtrl = TextEditingController(text: '5000');

  final List<Map<String, dynamic>> _tiers = [
    {
      'title': 'Niveau Bronze',
      'points': '0 - 199 pts',
      'benefit': '5% sur les commandes à emporter',
      'color': const Color(0xFFCD7F32),
      'members': 640,
    },
    {
      'title': 'Niveau Argent',
      'points': '200 - 499 pts',
      'benefit': 'Dessert offert dès 6 000 FCFA d\'achat',
      'color': const Color(0xFFC0C0C0),
      'members': 380,
    },
    {
      'title': 'Niveau Or (VIP)',
      'points': '500+ pts',
      'benefit': 'Livraison offerte & 10% sur toute la carte',
      'color': const Color(0xFFFFD700),
      'members': 225,
    },
  ];

  final List<Map<String, dynamic>> _topLoyalClients = [
    {'name': 'Aminata Ba', 'points': 840, 'orders': 28, 'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80'},
    {'name': 'Cheikh Sene', 'points': 720, 'orders': 22, 'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&auto=format&fit=crop&q=80'},
    {'name': 'Fatou Diop', 'points': 590, 'orders': 19, 'avatar': 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=100&auto=format&fit=crop&q=80'},
  ];

  @override
  void dispose() {
    _pointsPer1000Ctrl.dispose();
    _thresholdCtrl.dispose();
    _discountCtrl.dispose();
    _minOrderCtrl.dispose();
    super.dispose();
  }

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
          'Programme de Fidélité',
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
            // Status Switch Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _isActive ? Colors.green.shade200 : Colors.grey.shade300,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _isActive ? Colors.green.shade50 : Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.card_giftcard_rounded,
                      color: _isActive ? Colors.green.shade700 : Colors.grey,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isActive ? 'Programme de Fidélité Actif' : 'Programme en Pause',
                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          _isActive ? 'Vos clients cumulent des ChopPoints à chaque commande.' : 'Les points ne sont plus comptabilisés.',
                          style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: _isActive,
                    activeColor: Colors.green,
                    onChanged: (val) => setState(() => _isActive = val),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // KPI Cards
            Row(
              children: [
                _buildKpiCard('1 245', 'Clients fidélisés', Icons.people_outline_rounded, const Color(0xFF6C5CE7)),
                const SizedBox(width: 10),
                _buildKpiCard('320', 'Cadeaux réclamés', Icons.redeem_rounded, const Color(0xFF00B894)),
                const SizedBox(width: 10),
                _buildKpiCard('+18%', 'Rétention', Icons.trending_up_rounded, AppColors.primary),
              ],
            ),
            const SizedBox(height: 22),

            // Rules Configuration
            Text(
              'Règles d\'Attribution des Points',
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _pointsPer1000Ctrl,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Points par 1 000 FCFA',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _thresholdCtrl,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Seuil déblocage (pts)',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _discountCtrl,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Réduction offerte (FCFA)',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _minOrderCtrl,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Commande min (FCFA)',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  CustomButton(
                    text: 'Sauvegarder les règles',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Règles de fidélité mises à jour !'),
                          backgroundColor: Colors.green.shade700,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Tiers / Paliers
            Text(
              'Paliers de Récompense (Tiers)',
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),

            ..._tiers.map((tier) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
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
                      width: 12,
                      height: 48,
                      decoration: BoxDecoration(
                        color: tier['color'] as Color,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(tier['title'] as String, style: GoogleFonts.poppins(fontSize: 13.5, fontWeight: FontWeight.w700)),
                              Text(tier['points'] as String, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: tier['color'] as Color)),
                            ],
                          ),
                          Text(tier['benefit'] as String, style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary)),
                          Text('${tier['members']} clients actuels', style: GoogleFonts.poppins(fontSize: 10.5, color: AppColors.textMuted)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 20),

            // Top Loyal Clients
            Text(
              'Top Clients les Plus Fidèles',
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),

            ..._topLoyalClients.map((client) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(client['avatar'] as String),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(client['name'] as String, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700)),
                          Text('${client['orders']} commandes passées', style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 14, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            '${client['points']} pts',
                            style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.w700, color: Colors.amber.shade900),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildKpiCard(String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 8),
            Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            Text(label, style: GoogleFonts.poppins(fontSize: 10, color: AppColors.textSecondary), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
