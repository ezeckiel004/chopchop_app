import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../blocs/restaurant/restaurant_bloc.dart';
import '../../../blocs/restaurant/restaurant_event.dart';
import '../../../blocs/restaurant/restaurant_state.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';

class RestaurantSettingsScreen extends StatefulWidget {
  const RestaurantSettingsScreen({super.key});

  @override
  State<RestaurantSettingsScreen> createState() => _RestaurantSettingsScreenState();
}

class _RestaurantSettingsScreenState extends State<RestaurantSettingsScreen> {
  final TextEditingController _prepTimeCtrl = TextEditingController(text: '20-30 min');
  final TextEditingController _packagingFeeCtrl = TextEditingController(text: '300');
  final TextEditingController _phoneCtrl = TextEditingController(text: '+221 33 821 00 00');
  final TextEditingController _whatsappCtrl = TextEditingController(text: '+221 77 450 12 34');

  final List<Map<String, dynamic>> _schedule = [
    {'day': 'Lundi', 'hours': '11:00 - 23:00', 'isOpen': true},
    {'day': 'Mardi', 'hours': '11:00 - 23:00', 'isOpen': true},
    {'day': 'Mercredi', 'hours': '11:00 - 23:00', 'isOpen': true},
    {'day': 'Jeudi', 'hours': '11:00 - 23:30', 'isOpen': true},
    {'day': 'Vendredi', 'hours': '11:00 - 00:00', 'isOpen': true},
    {'day': 'Samedi', 'hours': '11:00 - 01:00', 'isOpen': true},
    {'day': 'Dimanche', 'hours': '12:00 - 23:00', 'isOpen': true},
  ];

  @override
  void dispose() {
    _prepTimeCtrl.dispose();
    _packagingFeeCtrl.dispose();
    _phoneCtrl.dispose();
    _whatsappCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RestaurantBloc, RestaurantState>(
      builder: (context, state) {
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
              'Paramètres de l\'Établissement',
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
                // Instant Service Status Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: state.isOpen ? Colors.green.shade200 : Colors.red.shade200,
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
                          color: state.isOpen ? Colors.green.shade50 : Colors.red.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          state.isOpen ? Icons.restaurant_rounded : Icons.pause_circle_filled_rounded,
                          color: state.isOpen ? Colors.green.shade700 : Colors.red.shade700,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.isOpen ? 'Restaurant Ouvert aux commandes' : 'Service Temporairement en Pause',
                              style: GoogleFonts.poppins(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              state.isOpen
                                  ? 'Vos plats sont visibles et commandables par les clients.'
                                  : 'Les clients ne peuvent pas passer commande actuellement.',
                              style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                      Switch.adaptive(
                        value: state.isOpen,
                        activeColor: Colors.green,
                        onChanged: (val) {
                          context.read<RestaurantBloc>().add(ToggleRestaurantOpenStatusEvent());
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // General Parameters
                Text(
                  'Préparation & Logistique',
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
                      TextField(
                        controller: _prepTimeCtrl,
                        decoration: InputDecoration(
                          labelText: 'Temps de préparation moyen affiché',
                          hintText: 'Ex: 20-30 min',
                          prefixIcon: const Icon(Icons.timer_outlined, color: AppColors.primary),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _packagingFeeCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Frais d\'emballage et couverts (FCFA)',
                          hintText: 'Ex: 300',
                          prefixIcon: const Icon(Icons.inventory_2_outlined, color: AppColors.primary),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Contact and WhatsApp
                Text(
                  'Contacts & WhatsApp Pro',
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
                      TextField(
                        controller: _whatsappCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          labelText: 'Numéro WhatsApp (Notifications commandes)',
                          prefixIcon: const Icon(Icons.chat_bubble_outline_rounded, color: Colors.green),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          labelText: 'Ligne directe restaurant',
                          prefixIcon: const Icon(Icons.phone_outlined, color: AppColors.primary),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Weekly opening hours
                Text(
                  'Horaires d\'Ouverture Hebdomadaires',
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
                    children: _schedule.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item['day'] as String,
                              style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
                            ),
                            Row(
                              children: [
                                Text(
                                  item['hours'] as String,
                                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                                ),
                                const SizedBox(width: 8),
                                Switch.adaptive(
                                  value: item['isOpen'] as bool,
                                  activeColor: AppColors.primary,
                                  onChanged: (val) {
                                    setState(() {
                                      item['isOpen'] = val;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 24),

                CustomButton(
                  text: 'Enregistrer les modifications',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Paramètres du restaurant mis à jour avec succès !'),
                        backgroundColor: Colors.green.shade700,
                      ),
                    );
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
}
