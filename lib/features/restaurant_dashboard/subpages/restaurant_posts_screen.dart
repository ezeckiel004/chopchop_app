import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';

class RestaurantPostsScreen extends StatefulWidget {
  const RestaurantPostsScreen({super.key});

  @override
  State<RestaurantPostsScreen> createState() => _RestaurantPostsScreenState();
}

class _RestaurantPostsScreenState extends State<RestaurantPostsScreen> {
  final List<Map<String, dynamic>> _posts = [
    {
      'id': 'pst_1',
      'title': '🔥 Nouveau Plat : Thiéboudienne Royale Penda Mbaye !',
      'content': 'Préparé avec du thiof frais de Soumbédioune, légumes de saison et riz rouge mijoté au feu de bois. Disponible dès ce midi !',
      'imageUrl': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&auto=format&fit=crop&q=80',
      'status': 'PUBLISHED',
      'likes': 142,
      'createdAt': 'Aujourd\'hui à 11:30',
    },
    {
      'id': 'pst_2',
      'title': '🎉 Soirée Grillades & Acoustique ce Vendredi',
      'content': 'Venez déguster nos dibiteries au feu de bois avec un concert live à partir de 20h. Pensez à réserver votre table via l\'application.',
      'imageUrl': 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800&auto=format&fit=crop&q=80',
      'status': 'PUBLISHED',
      'likes': 89,
      'createdAt': 'Hier à 18:00',
    },
    {
      'id': 'pst_3',
      'title': '🍹 Arrivage Jus Locaux Pur Gingembre & Bissap Menthe',
      'content': '100% naturels, sans sucre raffiné ajouté. Disponible en bouteille fraîche 50cl.',
      'imageUrl': 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=800&auto=format&fit=crop&q=80',
      'status': 'DRAFT',
      'likes': 0,
      'createdAt': 'Brouillon enregistré',
    },
  ];

  void _showAddEditPostDialog({Map<String, dynamic>? existingPost}) {
    final titleCtrl = TextEditingController(text: existingPost?['title'] ?? '');
    final contentCtrl = TextEditingController(text: existingPost?['content'] ?? '');
    final imageCtrl = TextEditingController(
      text: existingPost?['imageUrl'] ?? 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&auto=format&fit=crop&q=80',
    );
    bool isPublished = existingPost != null ? existingPost['status'] == 'PUBLISHED' : true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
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
                const SizedBox(height: 16),
                Text(
                  existingPost != null ? 'Modifier la publication' : 'Créer une actualité / Post',
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                Text(
                  'Visible instantanément par tous vos clients sur ChopChop',
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: titleCtrl,
                  decoration: InputDecoration(
                    labelText: 'Titre de l\'annonce *',
                    hintText: 'Ex: Spécial Dibiterie ce weekend',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),

                TextField(
                  controller: contentCtrl,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: 'Contenu du message *',
                    hintText: 'Détaillez votre offre, vos ingrédients ou l\'événement...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),

                TextField(
                  controller: imageCtrl,
                  decoration: InputDecoration(
                    labelText: 'URL de la photo d\'illustration',
                    prefixIcon: const Icon(Icons.image_outlined, color: AppColors.primary),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),

                // Status Switch
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isPublished ? 'Statut : Publié en direct' : 'Statut : Brouillon privé',
                            style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            isPublished ? 'Visible par les clients' : 'Non visible du public',
                            style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                      Switch.adaptive(
                        value: isPublished,
                        activeColor: Colors.green,
                        onChanged: (val) => setModalState(() => isPublished = val),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                CustomButton(
                  text: existingPost != null ? 'Enregistrer les modifications' : 'Publier l\'actualité',
                  onPressed: () {
                    if (titleCtrl.text.isEmpty || contentCtrl.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Veuillez remplir le titre et le contenu.')),
                      );
                      return;
                    }

                    setState(() {
                      if (existingPost != null) {
                        existingPost['title'] = titleCtrl.text.trim();
                        existingPost['content'] = contentCtrl.text.trim();
                        existingPost['imageUrl'] = imageCtrl.text.trim();
                        existingPost['status'] = isPublished ? 'PUBLISHED' : 'DRAFT';
                      } else {
                        _posts.insert(0, {
                          'id': 'pst_${DateTime.now().millisecondsSinceEpoch}',
                          'title': titleCtrl.text.trim(),
                          'content': contentCtrl.text.trim(),
                          'imageUrl': imageCtrl.text.trim().isNotEmpty
                              ? imageCtrl.text.trim()
                              : 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800&auto=format&fit=crop&q=80',
                          'status': isPublished ? 'PUBLISHED' : 'DRAFT',
                          'likes': 0,
                          'createdAt': 'À l\'instant',
                        });
                      }
                    });

                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(isPublished ? 'Actualité publiée avec succès !' : 'Brouillon enregistré !'),
                        backgroundColor: Colors.green.shade700,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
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
          'Actualités & Posts',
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
            // Top Action Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_posts.length} Publications',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'Annonces visibles sur votre vitrine',
                      style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary),
                    ),
                  ],
                ),
                ScaleTap(
                  onTap: () => _showAddEditPostDialog(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.add_rounded, color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Nouveau post',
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

            // Posts List
            ..._posts.map((post) {
              final isPublished = post['status'] == 'PUBLISHED';

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Post Image Banner
                    if (post['imageUrl'] != null)
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                        child: Stack(
                          children: [
                            Image.network(
                              post['imageUrl'],
                              height: 160,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                height: 160,
                                color: Colors.grey.shade200,
                                child: const Icon(Icons.image, size: 48, color: Colors.grey),
                              ),
                            ),
                            Positioned(
                              top: 12,
                              right: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isPublished ? Colors.green.shade600 : Colors.black54,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  isPublished ? 'En ligne' : 'Brouillon',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post['title'],
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            post['content'],
                            style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary, height: 1.4),
                          ),
                          const SizedBox(height: 12),
                          const Divider(height: 12, color: Color(0xFFF1F1F1)),
                          const SizedBox(height: 4),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.favorite_rounded, size: 16, color: Colors.red),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${post['likes']} likes',
                                    style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    post['createdAt'],
                                    style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textMuted),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined, size: 18, color: AppColors.textSecondary),
                                    onPressed: () => _showAddEditPostDialog(existingPost: post),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.red),
                                    onPressed: () {
                                      setState(() => _posts.remove(post));
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Publication supprimée.')),
                                      );
                                    },
                                  ),
                                ],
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
          ],
        ),
      ),
    );
  }
}
