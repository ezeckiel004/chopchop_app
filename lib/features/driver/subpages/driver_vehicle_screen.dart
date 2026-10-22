import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';

class DriverVehicleScreen extends StatefulWidget {
  const DriverVehicleScreen({super.key});

  @override
  State<DriverVehicleScreen> createState() => _DriverVehicleScreenState();
}

class _DriverVehicleScreenState extends State<DriverVehicleScreen> {
  String _vehicleType = 'MOTO'; // MOTO, SCOOTER, VELO, VOITURE
  final _modelCtrl = TextEditingController(text: 'Yamaha YBR 125');
  final _plateCtrl = TextEditingController(text: 'DK-4820-AB');
  bool _hasHelmet = true;
  bool _hasCoolerBag = true;

  final List<String> _availableZones = [
    'Dakar Plateau',
    'Almadies',
    'Ngor & Virage',
    'Ouakam & Mamelles',
    'Mermoz & Sacré-Cœur',
    'Point E & Fann',
    'Yoff & Ouest Foire',
    'Grand Dakar & HLM',
    'Maristes & Hann',
  ];

  final Set<String> _selectedZones = {
    'Dakar Plateau',
    'Almadies',
    'Point E & Fann',
    'Mermoz & Sacré-Cœur',
  };

  void _saveVehicleSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green.shade700,
        content: const Text('Véhicule et zones de livraison mis à jour avec succès !'),
      ),
    );
    Navigator.pop(context);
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
          'Mon Véhicule & Zones',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Vehicle Type Selector
            Text(
              'Type de Véhicule',
              style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildVehicleTypeOption('MOTO', 'Moto', Icons.two_wheeler_rounded),
                const SizedBox(width: 10),
                _buildVehicleTypeOption('SCOOTER', 'Scooter', Icons.moped_rounded),
                const SizedBox(width: 10),
                _buildVehicleTypeOption('VELO', 'Vélo / VAE', Icons.pedal_bike_rounded),
              ],
            ),
            const SizedBox(height: 20),

            // Vehicle Specs
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Modèle et Marque', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _modelCtrl,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.background,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      prefixIcon: const Icon(Icons.electric_moped_rounded, size: 20, color: AppColors.textSecondary),
                    ),
                  ),
                  const SizedBox(height: 14),

                  Text('Plaque d\'Immatriculation', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _plateCtrl,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.background,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      prefixIcon: const Icon(Icons.pin_rounded, size: 20, color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Equipment Check
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Équipements Obligatoires', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    value: _hasHelmet,
                    onChanged: (v) => setState(() => _hasHelmet = v),
                    title: Text('Casque de protection certifié', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
                    subtitle: Text('Obligatoire selon le code de la route sénégalais', style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary)),
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    value: _hasCoolerBag,
                    onChanged: (v) => setState(() => _hasCoolerBag = v),
                    title: Text('Sac isotherme ChopChop Pro', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
                    subtitle: Text('Maintien au chaud des repas et hygiène alimentaire', style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary)),
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Preferred Zones
            Text(
              'Zones de Livraison de Prédilection',
              style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              'Sélectionnez les quartiers où vous souhaitez recevoir des propositions de courses en priorité.',
              style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableZones.map((zone) {
                final isSelected = _selectedZones.contains(zone);
                return FilterChip(
                  label: Text(zone),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedZones.add(zone);
                      } else {
                        if (_selectedZones.length > 1) {
                          _selectedZones.remove(zone);
                        }
                      }
                    });
                  },
                  selectedColor: AppColors.primaryLight,
                  checkmarkColor: AppColors.primary,
                  labelStyle: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? AppColors.primary : AppColors.textPrimary,
                  ),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: isSelected ? AppColors.primary : Colors.black12),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 28),

            // Save button
            ElevatedButton(
              onPressed: _saveVehicleSettings,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(
                'Enregistrer les modifications',
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleTypeOption(String id, String label, IconData icon) {
    final isSelected = _vehicleType == id;
    return Expanded(
      child: ScaleTap(
        onTap: () => setState(() => _vehicleType = id),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryLight : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.black.withOpacity(0.06),
              width: isSelected ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6),
            ],
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? AppColors.primary : AppColors.textSecondary, size: 24),
              const SizedBox(height: 6),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
