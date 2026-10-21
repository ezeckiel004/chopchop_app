import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/animations/scale_tap.dart';
import '../../core/theme/app_colors.dart';

class RestaurantTemplatesScreen extends StatefulWidget {
  const RestaurantTemplatesScreen({super.key});

  @override
  State<RestaurantTemplatesScreen> createState() => _RestaurantTemplatesScreenState();
}

class _RestaurantTemplatesScreenState extends State<RestaurantTemplatesScreen> {
  String _selectedTemplateId = 'tmpl-1';

  final List<Map<String, dynamic>> _templates = [
    {
      'id': 'tmpl-1',
      'name': 'Bistrot Moderne (Recommandé)',
      'subtitle': 'Palette Corail & Ivoire • Cartes douces & Photos en rondelles',
      'preview': 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800&auto=format&fit=crop&q=80',
      'badge': 'Template Actuel',
      'accentColor': const Color(0xFFFF5C4D),
      'description': 'Idéal pour fast food, brasseries africaines et restaurants modernes. Grande fluidité et taux de conversion optimal.',
    },
    {
      'id': 'tmpl-2',
      'name': 'Gastronomique Luxe (Noir & Or)',
      'subtitle': 'Fond sombre texturé • Dorures élégantes • Typographie Serif',
      'preview': 'https://images.unsplash.com/photo-1544025162-d76694265947?w=800&auto=format&fit=crop&q=80',
      'badge': 'Premium',
      'accentColor': const Color(0xFFD4AF37),
      'description': 'Sublime les restaurants gastronomiques, lounges et rôtisseries haut de gamme. Merveilleux pour les cartes de vins et grillades.',
    },
    {
      'id': 'tmpl-3',
      'name': 'Street Food & Pop',
      'subtitle': 'Couleurs vives • Badges énergiques • Photos pleines largeur',
      'preview': 'https://images.unsplash.com/photo-1561758033-d89a9ad46330?w=800&auto=format&fit=crop&q=80',
      'badge': 'Populaire',
      'accentColor': const Color(0xFFFF7900),
      'description': 'Conçu spécialement pour les burgers, chawarmas, tacos, pastels et dibiteries urbaines.',
    },
    {
      'id': 'tmpl-4',
      'name': 'Minimaliste Épuré',
      'subtitle': 'Design scandinave • Grille compacte • Clarté maximale',
      'preview': 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800&auto=format&fit=crop&q=80',
      'badge': 'Tendance',
      'accentColor': const Color(0xFF2C3E50),
      'description': 'Sobriété et élégance contemporaine. Les photos des plats ressortent avec une grande pureté.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ScaleTap(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
                ],
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.textPrimary),
            ),
          ),
        ),
        title: Text(
          'Templates de Vitrine Publique',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personnalisez le design de votre restaurant',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Choisissez le template qui reflète au mieux l\'identité et l\'ambiance de votre établissement pour vos clients.',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),

            ..._templates.map((tmpl) {
              final isSelected = _selectedTemplateId == tmpl['id'];
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Preview image banner
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                          child: Image.network(
                            tmpl['preview'] as String,
                            height: 150,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              tmpl['badge'] as String,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        if (isSelected)
                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check, color: Colors.white, size: 16),
                            ),
                          ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tmpl['name'] as String,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            tmpl['subtitle'] as String,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: tmpl['accentColor'] as Color,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            tmpl['description'] as String,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: ScaleTap(
                                  onTap: () {
                                    setState(() => _selectedTemplateId = tmpl['id'] as String);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Template "${tmpl['name']}" activé avec succès !')),
                                    );
                                  },
                                  child: Container(
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: isSelected ? AppColors.primary : AppColors.primaryLight,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Center(
                                      child: Text(
                                        isSelected ? 'Template Actif' : 'Choisir ce template',
                                        style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: isSelected ? Colors.white : AppColors.primary,
                                        ),
                                      ),
                                    ),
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
              );
            }),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
