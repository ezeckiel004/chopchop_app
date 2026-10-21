import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';

class DriverKycScreen extends StatelessWidget {
  const DriverKycScreen({super.key});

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
          'Dossier KYC & Conformité',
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
            // Status Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.verified_user_rounded, color: Colors.green.shade700, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Compte Livreur 100% Vérifié',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.green.shade900,
                          ),
                        ),
                        Text(
                          'Tous vos documents légaux sont à jour et conformes.',
                          style: GoogleFonts.poppins(fontSize: 11.5, color: Colors.green.shade800),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'Documents Réglementaires',
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),

            _buildDocumentTile(
              context: context,
              title: 'Carte Nationale d\'Identité (CNI)',
              subtitle: 'N° 1 750 1994 00234 • Expire en 2030',
              icon: Icons.badge_outlined,
              isValidated: true,
            ),
            const SizedBox(height: 12),

            _buildDocumentTile(
              context: context,
              title: 'Permis de Conduire (Catégorie A1/A)',
              subtitle: 'N° SN-DK-84920 • Expire en 2028',
              icon: Icons.card_membership_rounded,
              isValidated: true,
            ),
            const SizedBox(height: 12),

            _buildDocumentTile(
              context: context,
              title: 'Assurance Deux-Roues Pro',
              subtitle: 'Police Sunu Assurances N° 441029 • À jour',
              icon: Icons.security_rounded,
              isValidated: true,
            ),
            const SizedBox(height: 12),

            _buildDocumentTile(
              context: context,
              title: 'Certificat d\'Immatriculation (Carte Grise)',
              subtitle: 'Plaque : DK-4820-AB (Yamaha YBR 125)',
              icon: Icons.two_wheeler_rounded,
              isValidated: true,
            ),
            const SizedBox(height: 24),

            CustomButton(
              text: 'Téléverser un document mis à jour',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sélectionnez un fichier ou prenez une photo.')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isValidated,
  }) {
    return Container(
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
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.check, size: 12, color: Colors.green.shade700),
                const SizedBox(width: 2),
                Text(
                  'Validé',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.green.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
