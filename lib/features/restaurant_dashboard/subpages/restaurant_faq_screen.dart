import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';

class RestaurantFaqScreen extends StatefulWidget {
  const RestaurantFaqScreen({super.key});

  @override
  State<RestaurantFaqScreen> createState() => _RestaurantFaqScreenState();
}

class _RestaurantFaqScreenState extends State<RestaurantFaqScreen> {
  final List<Map<String, dynamic>> _faqs = [
    {
      'id': 'faq-1',
      'question': 'Vos viandes et volailles sont-elles 100% Halal ?',
      'answer': 'Oui, toutes nos viandes (bœuf, mouton, poulet) sont certifiées Halal et achetées localement auprès d\'éleveurs agréés.',
      'displayOrder': 1,
    },
    {
      'id': 'faq-2',
      'question': 'Proposez-vous des options végétariennes ou vegan ?',
      'answer': 'Absolument ! Notre Thiéboudienne végétarien aux légumes de saison et nos bananes plantains frites (Aloko) sont disponibles tous les jours.',
      'displayOrder': 2,
    },
    {
      'id': 'faq-3',
      'question': 'Quel est le délai moyen de préparation des commandes ?',
      'answer': 'Toutes nos commandes sont préparées à la minute. Comptez en moyenne entre 15 et 25 minutes de préparation selon l\'affluence.',
      'displayOrder': 3,
    },
    {
      'id': 'faq-4',
      'question': 'Peut-on réserver pour un événement ou un groupe ?',
      'answer': 'Oui, nous accueillons les anniversaires et repas d\'entreprise jusqu\'à 30 personnes. Utilisez l\'onglet Réservations de l\'application.',
      'displayOrder': 4,
    },
  ];

  void _showFaqEditor({Map<String, dynamic>? faq}) {
    final isEditing = faq != null;
    final questionCtrl = TextEditingController(text: isEditing ? faq['question'] : '');
    final answerCtrl = TextEditingController(text: isEditing ? faq['answer'] : '');
    final orderCtrl = TextEditingController(text: isEditing ? '${faq['displayOrder']}' : '${_faqs.length + 1}');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isEditing ? 'Modifier la question' : 'Nouvelle Question FAQ',
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              Text('Question client', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextField(
                controller: questionCtrl,
                decoration: InputDecoration(
                  hintText: 'Ex: Vos viandes sont-elles Halal ?',
                  filled: true,
                  fillColor: AppColors.background,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 14),

              Text('Réponse du restaurant', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextField(
                controller: answerCtrl,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Rédigez une réponse claire et rassurante...',
                  filled: true,
                  fillColor: AppColors.background,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 14),

              Text('Ordre d\'affichage', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextField(
                controller: orderCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '1',
                  filled: true,
                  fillColor: AppColors.background,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 22),

              ElevatedButton(
                onPressed: () {
                  if (questionCtrl.text.trim().isEmpty || answerCtrl.text.trim().isEmpty) return;
                  Navigator.pop(ctx);
                  setState(() {
                    if (isEditing) {
                      faq['question'] = questionCtrl.text.trim();
                      faq['answer'] = answerCtrl.text.trim();
                      faq['displayOrder'] = int.tryParse(orderCtrl.text.trim()) ?? 1;
                    } else {
                      _faqs.add({
                        'id': 'faq-${DateTime.now().millisecondsSinceEpoch}',
                        'question': questionCtrl.text.trim(),
                        'answer': answerCtrl.text.trim(),
                        'displayOrder': int.tryParse(orderCtrl.text.trim()) ?? (_faqs.length + 1),
                      });
                    }
                    _faqs.sort((a, b) => (a['displayOrder'] as int).compareTo(b['displayOrder'] as int));
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green.shade700,
                      content: Text(isEditing ? 'Question mise à jour !' : 'Question ajoutée à votre vitrine !'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  isEditing ? 'Sauvegarder' : 'Ajouter à la FAQ',
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _deleteFaq(String id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Supprimer cette question ?', style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
        content: Text('Cette question ne sera plus visible sur votre vitrine publique.', style: GoogleFonts.poppins(fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Annuler', style: GoogleFonts.poppins(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() => _faqs.removeWhere((f) => f['id'] == id));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Question supprimée.')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600),
            child: Text('Supprimer', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'FAQ Vitrine & Aide',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded, color: AppColors.primary, size: 26),
            onPressed: () => _showFaqEditor(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Info Card
            Container(
              padding: const EdgeInsets.all(16),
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
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.help_center_rounded, color: AppColors.primary, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Questions fréquentes vitrine',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Les questions ci-dessous sont visibles par les clients sur la page de votre restaurant.',
                          style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Questions publiées (${_faqs.length})',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                ScaleTap(
                  onTap: () => _showFaqEditor(),
                  child: Text(
                    '+ Ajouter',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _faqs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final faq = _faqs[index];
                return _buildFaqCard(faq);
              },
            ),
            const SizedBox(height: 24),

            // ChopChop Support Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2C3E50), Color(0xFF34495E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.headset_mic_rounded, color: Colors.white, size: 22),
                      const SizedBox(width: 10),
                      Text(
                        'Besoin d\'assistance technique ?',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Notre équipe support dédiée aux restaurateurs partenaires est disponible 7j/7 de 8h à 23h.',
                    style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: ScaleTap(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Ouverture WhatsApp Support ChopChop (+221 77 000 00 00)...')),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.green.shade600,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.chat_rounded, color: Colors.white, size: 16),
                                const SizedBox(width: 6),
                                Text(
                                  'WhatsApp Pro',
                                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ScaleTap(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Appel support téléphonique au 33 800 00 00...')),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.call_rounded, color: Color(0xFF2C3E50), size: 16),
                                const SizedBox(width: 6),
                                Text(
                                  'Appeler',
                                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700, color: const Color(0xFF2C3E50)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildFaqCard(Map<String, dynamic> faq) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '#${faq['displayOrder']}',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  faq['question'],
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_rounded, size: 18, color: Color(0xFF0984E3)),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => _showFaqEditor(faq: faq),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.red),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => _deleteFaq(faq['id']),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            faq['answer'],
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
