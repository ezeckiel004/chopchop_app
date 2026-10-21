import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';

class RestaurantPromotionsScreen extends StatefulWidget {
  const RestaurantPromotionsScreen({super.key});

  @override
  State<RestaurantPromotionsScreen> createState() => _RestaurantPromotionsScreenState();
}

class _RestaurantPromotionsScreenState extends State<RestaurantPromotionsScreen> {
  final List<Map<String, dynamic>> _promos = [
    {
      'id': 'prm_1',
      'code': 'CHOP10',
      'discount': '10% de réduction',
      'description': 'Valable sur toute la carte pour toute commande > 5 000 FCFA',
      'usedCount': 48,
      'expires': '30 Nov 2026',
      'isActive': true,
    },
    {
      'id': 'prm_2',
      'code': 'BIENVENUE',
      'discount': '1 500 FCFA offerts',
      'description': 'Offre de bienvenue réservée aux nouveaux clients',
      'usedCount': 112,
      'expires': 'Permanent',
      'isActive': true,
    },
    {
      'id': 'prm_3',
      'code': 'WEEKENDGRILL',
      'discount': '15% sur les grillades',
      'description': 'Valable les samedis et dimanches',
      'usedCount': 34,
      'expires': '15 Déc 2026',
      'isActive': false,
    },
  ];

  void _showAddPromoSheet(BuildContext context) {
    final codeCtrl = TextEditingController();
    final discountCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Créer un Code Promotionnel',
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            Text(
              'Boostez vos commandes en partageant ce code à vos clients',
              style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: codeCtrl,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                labelText: 'Code Promo (ex: SPECIAL20) *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 14),

            TextField(
              controller: discountCtrl,
              decoration: InputDecoration(
                labelText: 'Valeur de la réduction (ex: 20% ou 1000 FCFA) *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 14),

            TextField(
              controller: descCtrl,
              decoration: InputDecoration(
                labelText: 'Conditions d\'application',
                hintText: 'Ex: Valable dès 6 000 FCFA d\'achat',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 22),

            CustomButton(
              text: 'Publier le code promo',
              onPressed: () {
                if (codeCtrl.text.isEmpty || discountCtrl.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Veuillez renseigner le code et la remise.')),
                  );
                  return;
                }

                setState(() {
                  _promos.insert(0, {
                    'id': 'prm_${DateTime.now().millisecondsSinceEpoch}',
                    'code': codeCtrl.text.trim().toUpperCase(),
                    'discount': discountCtrl.text.trim(),
                    'description': descCtrl.text.trim().isNotEmpty
                        ? descCtrl.text.trim()
                        : 'Offre promotionnelle temporaire',
                    'usedCount': 0,
                    'expires': 'Fin de mois',
                    'isActive': true,
                  });
                });

                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Code ${codeCtrl.text.trim().toUpperCase()} activé !'),
                    backgroundColor: Colors.green.shade700,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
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
          'Codes Promotionnels & Offres',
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
            // Top Action
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_promos.length} Codes configurés',
                  style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                ScaleTap(
                  onTap: () => _showAddPromoSheet(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.add_rounded, color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Créer un code',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            ..._promos.map((promo) {
              final bool isActive = promo['isActive'] as bool;
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isActive ? AppColors.primary.withOpacity(0.3) : Colors.transparent,
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.local_offer_rounded, size: 14, color: AppColors.primary),
                                  const SizedBox(width: 6),
                                  Text(
                                    promo['code'] as String,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                      color: AppColors.primary,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.copy_rounded, size: 16, color: AppColors.textMuted),
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: promo['code'] as String));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Code ${promo['code']} copié !'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        Switch.adaptive(
                          value: isActive,
                          activeColor: AppColors.primary,
                          onChanged: (val) {
                            setState(() {
                              promo['isActive'] = val;
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    Text(
                      promo['discount'] as String,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      promo['description'] as String,
                      style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: Color(0xFFF1F1F1)),
                    const SizedBox(height: 4),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Utilisé ${promo['usedCount']} fois',
                          style: GoogleFonts.poppins(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade700,
                          ),
                        ),
                        Text(
                          'Expire : ${promo['expires']}',
                          style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
