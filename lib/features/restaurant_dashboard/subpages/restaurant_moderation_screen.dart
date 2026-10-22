import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';

class RestaurantModerationScreen extends StatefulWidget {
  const RestaurantModerationScreen({super.key});

  @override
  State<RestaurantModerationScreen> createState() => _RestaurantModerationScreenState();
}

class _RestaurantModerationScreenState extends State<RestaurantModerationScreen> {
  String _selectedFilter = 'ALL'; // ALL, PENDING, APPROVED, REJECTED

  final List<Map<String, dynamic>> _reviews = [
    {
      'id': 'rev_1',
      'authorName': 'Fatou Kiné Diop',
      'dishName': 'Thiéboudienne Penda Mbaye',
      'rating': 5,
      'comment': 'Absolument succulent ! Le poisson était ultra frais, le riz bien parfumé. Livraison rapide et repas encore fumant.',
      'status': 'APPROVED',
      'createdAt': 'Il y a 2 heures',
      'restaurantReply': 'Merci infiniment Fatou ! C\'est un plaisir de vous régaler.',
    },
    {
      'id': 'rev_2',
      'authorName': 'Ibrahima Ndiaye',
      'dishName': 'Yassa Poulet Braisé',
      'rating': 4,
      'comment': 'Très bon goût d\'oignons caramélisés et citronnés. Juste un petit peu plus de sauce aurait été parfait.',
      'status': 'PENDING',
      'createdAt': 'Hier à 21:15',
      'restaurantReply': null,
    },
    {
      'id': 'rev_3',
      'authorName': 'Marc Leroy',
      'dishName': 'Pastels au Thon',
      'rating': 5,
      'comment': 'La pâte des pastels est croustillante à souhait et la sauce tomate pimentée est divine. Je recommande à 100%.',
      'status': 'APPROVED',
      'createdAt': '19 Oct à 14:30',
      'restaurantReply': null,
    },
    {
      'id': 'rev_4',
      'authorName': 'Abdoulaye Sow',
      'dishName': 'Dibi d\'Agneau Grillé',
      'rating': 2,
      'comment': 'Viande un peu trop cuite à mon goût lors de ma commande de samedi soir.',
      'status': 'REJECTED',
      'createdAt': '17 Oct à 22:00',
      'restaurantReply': null,
    },
  ];

  void _showReplyDialog(Map<String, dynamic> review) {
    final replyCtrl = TextEditingController(text: review['restaurantReply'] ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          'Répondre à ${review['authorName']}',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '« ${review['comment']} »',
              style: GoogleFonts.poppins(fontSize: 12, fontStyle: FontStyle.italic, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: replyCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Écrivez votre message public de réponse...',
                hintStyle: GoogleFonts.poppins(fontSize: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ],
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
              setState(() {
                review['restaurantReply'] = replyCtrl.text.trim();
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Votre réponse a été publiée !')),
              );
            },
            child: Text('Publier', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredReviews = _reviews.where((r) {
      if (_selectedFilter == 'ALL') return true;
      return r['status'] == _selectedFilter;
    }).toList();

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
          'Modération des Avis Clients',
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
            // Rating Header Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '4.8',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: Colors.amber.shade900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: List.generate(
                            5,
                            (i) => const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Note Moyenne • 124 Avis clients vérifiés',
                          style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                        ),
                        Text(
                          '96% de recommandations positives',
                          style: GoogleFonts.poppins(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Filter Tabs
            Row(
              children: [
                _buildFilterPill('ALL', 'Tous (${_reviews.length})'),
                const SizedBox(width: 6),
                _buildFilterPill('PENDING', 'En attente'),
                const SizedBox(width: 6),
                _buildFilterPill('APPROVED', 'Approuvés'),
                const SizedBox(width: 6),
                _buildFilterPill('REJECTED', 'Rejetés'),
              ],
            ),
            const SizedBox(height: 16),

            // Reviews List
            ...filteredReviews.map((review) {
              final status = review['status'] as String;

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top: Name, Rating, Status
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: AppColors.primaryLight,
                              child: Text(
                                (review['authorName'] as String).substring(0, 1),
                                style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  review['authorName'] as String,
                                  style: GoogleFonts.poppins(fontSize: 13.5, fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  review['createdAt'] as String,
                                  style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textMuted),
                                ),
                              ],
                            ),
                          ],
                        ),
                        _buildStatusBadge(status),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Stars + Dish Name
                    Row(
                      children: [
                        Row(
                          children: List.generate(
                            5,
                            (i) => Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: i < (review['rating'] as int) ? Colors.amber : Colors.grey.shade300,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '• ${review['dishName']}',
                          style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.w600, color: AppColors.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    Text(
                      review['comment'] as String,
                      style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textPrimary, height: 1.4),
                    ),

                    // Restaurant Reply Box if exists
                    if (review['restaurantReply'] != null) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.reply_rounded, size: 14, color: AppColors.primary),
                                const SizedBox(width: 4),
                                Text(
                                  'Réponse de l\'établissement',
                                  style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              review['restaurantReply'] as String,
                              style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 12),
                    const Divider(height: 8, color: Color(0xFFF1F1F1)),
                    const SizedBox(height: 6),

                    // Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (status != 'APPROVED')
                          TextButton.icon(
                            icon: const Icon(Icons.check_circle_outline, size: 16, color: Colors.green),
                            label: Text('Approuver', style: GoogleFonts.poppins(fontSize: 11.5, color: Colors.green.shade700, fontWeight: FontWeight.w700)),
                            onPressed: () {
                              setState(() => review['status'] = 'APPROVED');
                            },
                          ),
                        if (status != 'REJECTED')
                          TextButton.icon(
                            icon: const Icon(Icons.cancel_outlined, size: 16, color: Colors.red),
                            label: Text('Rejeter', style: GoogleFonts.poppins(fontSize: 11.5, color: Colors.red.shade700, fontWeight: FontWeight.w700)),
                            onPressed: () {
                              setState(() => review['status'] = 'REJECTED');
                            },
                          ),
                        TextButton.icon(
                          icon: const Icon(Icons.chat_bubble_outline_rounded, size: 16, color: AppColors.primary),
                          label: Text(
                            review['restaurantReply'] != null ? 'Modifier réponse' : 'Répondre',
                            style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.primary, fontWeight: FontWeight.w700),
                          ),
                          onPressed: () => _showReplyDialog(review),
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

  Widget _buildFilterPill(String id, String label) {
    final isSelected = _selectedFilter == id;
    return Expanded(
      child: ScaleTap(
        onTap: () => setState(() => _selectedFilter = id),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.grey.shade300,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bg;
    Color text;
    String label;

    switch (status) {
      case 'APPROVED':
        bg = Colors.green.shade50;
        text = Colors.green.shade700;
        label = 'Approuvé';
        break;
      case 'PENDING':
        bg = Colors.amber.shade50;
        text = Colors.amber.shade800;
        label = 'En attente';
        break;
      default:
        bg = Colors.red.shade50;
        text = Colors.red.shade700;
        label = 'Rejeté';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700, color: text),
      ),
    );
  }
}
