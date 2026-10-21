import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../blocs/driver/driver_bloc.dart';
import '../../blocs/driver/driver_event.dart';
import '../../blocs/driver/driver_state.dart';
import '../../core/animations/scale_tap.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/custom_button.dart';
import '../../data/models/delivery_model.dart';
import '../chat/chat_screen.dart';

class DriverDeliveryScreen extends StatefulWidget {
  final DeliveryMissionModel mission;

  const DriverDeliveryScreen({super.key, required this.mission});

  @override
  State<DriverDeliveryScreen> createState() => _DriverDeliveryScreenState();
}

class _DriverDeliveryScreenState extends State<DriverDeliveryScreen> {
  bool _cashReceivedByDriver = false;

  void _callCustomer() async {
    final uri = Uri.parse('tel:${widget.mission.customerPhone}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DriverBloc, DriverState>(
      builder: (context, state) {
        final currentMission = state.missions.firstWhere(
          (m) => m.id == widget.mission.id,
          orElse: () => widget.mission,
        );

        final step = currentMission.step;
        final isCash = currentMission.isCashPayment;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [
              // Simulated Map with route
              Positioned.fill(
                child: Column(
                  children: [
                    Expanded(
                      flex: 5,
                      child: Stack(
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                  'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=1000&auto=format&fit=crop&q=80',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Container(color: Colors.black.withOpacity(0.1)),
                          Center(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withOpacity(0.4),
                                    blurRadius: 16,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.motorcycle_rounded,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Expanded(flex: 6, child: SizedBox()),
                  ],
                ),
              ),

              // Back button
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ScaleTap(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
                        ],
                      ),
                      child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.textPrimary),
                    ),
                  ),
                ),
              ),

              // Bottom Delivery Workflow Sheet
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.62,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -6)),
                    ],
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Header Status
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _getStepTitle(step),
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                currentMission.distanceToDestination,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Restaurant & Destination Cards
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.storefront_rounded, color: AppColors.primary, size: 20),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      currentMission.restaurantName,
                                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(height: 16),
                              Row(
                                children: [
                                  const Icon(Icons.location_on_rounded, color: Colors.green, size: 20),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      currentMission.customerAddress,
                                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Financial breakdown box (Mandatory distinction)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isCash ? Colors.amber.shade50 : Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isCash ? Colors.amber.shade300 : Colors.blue.shade200,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    isCash ? Icons.payments_rounded : Icons.credit_card_rounded,
                                    color: isCash ? Colors.amber.shade900 : Colors.blue.shade900,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    isCash ? 'Paiement Espèces à encaisser' : 'Paiement Mobile Money / Carte déjà réglé',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: isCash ? Colors.amber.shade900 : Colors.blue.shade900,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              if (isCash) ...[
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Prix des mets (À reverser au resto) :',
                                      style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textPrimary),
                                    ),
                                    Text(
                                      Formatters.formatFCFA(currentMission.dishAmountOwedToRestaurant),
                                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                              ],
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Votre gain de livraison :',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green.shade800,
                                    ),
                                  ),
                                  Text(
                                    Formatters.formatFCFA(currentMission.deliveryFeeEarning),
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.green.shade800,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Customer contact buttons
                        Row(
                          children: [
                            Expanded(
                              child: ScaleTap(
                                onTap: _callCustomer,
                                child: Container(
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.phone, size: 16, color: AppColors.textPrimary),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Appeler client',
                                        style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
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
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => ChatScreen(title: currentMission.customerName)),
                                  );
                                },
                                child: Container(
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.chat_bubble_outline, size: 16, color: AppColors.primary),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Chat client',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Cash confirmation mandatory toggle (if at delivering stage and isCash)
                        if (step == DeliveryStep.deliveringToCustomer && isCash) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: _cashReceivedByDriver ? Colors.green.shade50 : Colors.red.shade50,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: _cashReceivedByDriver ? Colors.green.shade300 : Colors.red.shade200,
                              ),
                            ),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: _cashReceivedByDriver,
                                  activeColor: Colors.green.shade700,
                                  onChanged: (val) {
                                    setState(() => _cashReceivedByDriver = val ?? false);
                                    if (val == true) {
                                      context.read<DriverBloc>().add(ConfirmCashReceiptByDriver(currentMission.id));
                                    }
                                  },
                                ),
                                Expanded(
                                  child: Text(
                                    'J\'ai bien encaissé ${Formatters.formatFCFA(currentMission.dishAmountOwedToRestaurant + currentMission.deliveryFeeEarning)} en espèces',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: _cashReceivedByDriver ? Colors.green.shade800 : Colors.red.shade800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Main Next Step Button
                        CustomButton(
                          text: _getButtonText(step, isCash),
                          onPressed: (step == DeliveryStep.deliveringToCustomer && isCash && !_cashReceivedByDriver)
                              ? () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Veuillez cocher la confirmation d\'encaissement des espèces.'),
                                    ),
                                  );
                                }
                              : () {
                                  if (step == DeliveryStep.goingToRestaurant) {
                                    context.read<DriverBloc>().add(UpdateDeliveryStep(currentMission.id, DeliveryStep.atRestaurant));
                                  } else if (step == DeliveryStep.atRestaurant) {
                                    context.read<DriverBloc>().add(UpdateDeliveryStep(currentMission.id, DeliveryStep.deliveringToCustomer));
                                  } else if (step == DeliveryStep.deliveringToCustomer) {
                                    context.read<DriverBloc>().add(CompleteDeliveryMission(currentMission.id));
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Livraison terminée avec succès ! Félicitations.')),
                                    );
                                  }
                                },
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getStepTitle(DeliveryStep step) {
    switch (step) {
      case DeliveryStep.assigned:
      case DeliveryStep.headingToRestaurant:
      case DeliveryStep.goingToRestaurant:
        return 'En route vers le restaurant';
      case DeliveryStep.atRestaurant:
      case DeliveryStep.pickedUp:
        return 'Au restaurant • Récupération';
      case DeliveryStep.headingToCustomer:
      case DeliveryStep.deliveringToCustomer:
        return 'En route vers le client';
      case DeliveryStep.delivered:
      case DeliveryStep.completed:
        return 'Course terminée';
    }
  }

  String _getButtonText(DeliveryStep step, bool isCash) {
    switch (step) {
      case DeliveryStep.assigned:
      case DeliveryStep.headingToRestaurant:
      case DeliveryStep.goingToRestaurant:
        return 'Je suis arrivé au restaurant';
      case DeliveryStep.atRestaurant:
      case DeliveryStep.pickedUp:
        return 'Commande récupérée, je pars';
      case DeliveryStep.headingToCustomer:
      case DeliveryStep.deliveringToCustomer:
        return isCash ? 'Valider paiement et marquer livrée' : 'Confirmer la remise au client';
      case DeliveryStep.delivered:
      case DeliveryStep.completed:
        return 'Terminé';
    }
  }
}
