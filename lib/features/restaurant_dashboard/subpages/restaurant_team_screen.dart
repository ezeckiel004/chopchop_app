import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';

class RestaurantTeamScreen extends StatefulWidget {
  const RestaurantTeamScreen({super.key});

  @override
  State<RestaurantTeamScreen> createState() => _RestaurantTeamScreenState();
}

class _RestaurantTeamScreenState extends State<RestaurantTeamScreen> {
  final List<Map<String, dynamic>> _teamMembers = [
    {
      'id': 'stf_1',
      'name': 'Ousmane Diaw',
      'role': 'Gérant & Propriétaire',
      'roleCode': 'MANAGER',
      'phone': '+221 77 100 20 30',
      'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&auto=format&fit=crop&q=80',
      'isOnShift': true,
      'isOwner': true,
    },
    {
      'id': 'stf_2',
      'name': 'Cheikh Bamba',
      'role': 'Chef Cuisinier',
      'roleCode': 'CHEF',
      'phone': '+221 77 234 56 78',
      'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&auto=format&fit=crop&q=80',
      'isOnShift': true,
      'isOwner': false,
    },
    {
      'id': 'stf_3',
      'name': 'Aïssatou Ndiaye',
      'role': 'Responsable Salle & Réservations',
      'roleCode': 'SERVEUR',
      'phone': '+221 76 890 12 34',
      'avatar': 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=200&auto=format&fit=crop&q=80',
      'isOnShift': true,
      'isOwner': false,
    },
    {
      'id': 'stf_4',
      'name': 'Moussa Sarr',
      'role': 'Cuisinier Grilleur',
      'roleCode': 'CHEF',
      'phone': '+221 78 456 78 90',
      'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&auto=format&fit=crop&q=80',
      'isOnShift': false,
      'isOwner': false,
    },
  ];

  void _showAddMemberSheet(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    String roleCode = 'CHEF';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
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
                'Inviter un collaborateur',
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              Text(
                'L\'invité recevra un accès sécurisé à son espace de travail ChopChop',
                style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 20),

              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: 'Nom complet *',
                  hintText: 'Ex: Fatou Sow',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 14),

              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Numéro WhatsApp / Téléphone *',
                  hintText: 'Ex: +221 77 123 45 67',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 14),

              DropdownButtonFormField<String>(
                value: roleCode,
                decoration: InputDecoration(
                  labelText: 'Rôle & Permissions *',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
                items: const [
                  DropdownMenuItem(value: 'CHEF', child: Text('Cuisine / Cuisinier (Commandes & Menu)')),
                  DropdownMenuItem(value: 'SERVEUR', child: Text('Salle & Tables (Réservations)')),
                  DropdownMenuItem(value: 'CAISSIER', child: Text('Caisse (Encaissements)')),
                  DropdownMenuItem(value: 'MANAGER', child: Text('Gérant Adjoint (Accès complet)')),
                ],
                onChanged: (val) {
                  if (val != null) setSheetState(() => roleCode = val);
                },
              ),
              const SizedBox(height: 22),

              CustomButton(
                text: 'Envoyer l\'invitation WhatsApp',
                onPressed: () {
                  if (nameCtrl.text.isEmpty || phoneCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Veuillez remplir le nom et le téléphone.')),
                    );
                    return;
                  }

                  setState(() {
                    _teamMembers.add({
                      'id': 'stf_${DateTime.now().millisecondsSinceEpoch}',
                      'name': nameCtrl.text.trim(),
                      'role': roleCode == 'CHEF'
                          ? 'Cuisinier'
                          : roleCode == 'SERVEUR'
                              ? 'Serveur'
                              : roleCode == 'CAISSIER'
                                  ? 'Caissier'
                                  : 'Gérant Adjoint',
                      'roleCode': roleCode,
                      'phone': phoneCtrl.text.trim(),
                      'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200&auto=format&fit=crop&q=80',
                      'isOnShift': true,
                      'isOwner': false,
                    });
                  });

                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Invitation envoyée à ${nameCtrl.text.trim()} !'),
                      backgroundColor: Colors.green.shade700,
                    ),
                  );
                },
              ),
            ],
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
          'Équipe & Collaborateurs',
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
            // Top Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_teamMembers.length} Collaborateurs actifs',
                        style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '${_teamMembers.where((m) => m['isOnShift'] == true).length} actuellement en service',
                        style: GoogleFonts.poppins(fontSize: 12, color: Colors.green.shade700, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  ScaleTap(
                    onTap: () => _showAddMemberSheet(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.person_add_alt_1_rounded, color: Colors.white, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'Inviter',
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
            ),
            const SizedBox(height: 18),

            Text(
              'Membres de l\'établissement',
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),

            ..._teamMembers.map((member) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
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
                    CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(member['avatar'] as String),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                member['name'] as String,
                                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700),
                              ),
                              if (member['isOwner'] == true) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.amber.shade100,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'Admin',
                                    style: GoogleFonts.poppins(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.amber.shade900,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          Text(
                            member['role'] as String,
                            style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary),
                          ),
                          Text(
                            member['phone'] as String,
                            style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Transform.scale(
                          scale: 0.8,
                          child: Switch.adaptive(
                            value: member['isOnShift'] as bool,
                            activeColor: Colors.green,
                            onChanged: (val) {
                              setState(() {
                                member['isOnShift'] = val;
                              });
                            },
                          ),
                        ),
                        Text(
                          member['isOnShift'] == true ? 'En service' : 'Absent',
                          style: GoogleFonts.poppins(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: member['isOnShift'] == true ? Colors.green.shade700 : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 20),

            // Role guide container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.security_rounded, size: 18, color: Colors.blue.shade800),
                      const SizedBox(width: 8),
                      Text(
                        'Isolation des rôles & Sécurité',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: Colors.blue.shade900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Le Staff Cuisine voit uniquement les commandes en direct et la disponibilité des plats.\n• Les Serveurs gèrent le plan de table et les réservations.\n• Seul le Gérant accède à la caisse, aux finances et au compte de virement.',
                    style: GoogleFonts.poppins(fontSize: 11.5, color: Colors.blue.shade900, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
