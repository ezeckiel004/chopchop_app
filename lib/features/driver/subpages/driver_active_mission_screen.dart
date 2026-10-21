import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../blocs/driver/driver_bloc.dart';
import '../../../blocs/driver/driver_event.dart';
import '../../../blocs/driver/driver_state.dart';
import '../../../blocs/orders/orders_bloc.dart';
import '../../../blocs/orders/orders_event.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../data/models/delivery_model.dart';
import '../../../data/models/order_model.dart';
import '../../chat/chat_screen.dart';

class DriverActiveMissionScreen extends StatefulWidget {
  final DeliveryMissionModel mission;

  const DriverActiveMissionScreen({super.key, required this.mission});

  @override
  State<DriverActiveMissionScreen> createState() => _DriverActiveMissionScreenState();
}

class _DriverActiveMissionScreenState extends State<DriverActiveMissionScreen> {
  bool _cashReceivedFromCustomer = false;

  void _callPhone(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _openGoogleMaps(String address) async {
    final encoded = Uri.encodeComponent(address);
    final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$encoded');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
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
              // Top Background Stylized Map
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: MediaQuery.of(context).size.height * 0.42,
                child: Stack(
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFFE8EEF5),
                        image: DecorationImage(
                          image: NetworkImage(
                            'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=1200&auto=format&fit=crop&q=80',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.5),
                            Colors.transparent,
                            AppColors.background,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    // Floating Route Indicators on Map
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.navigation_rounded, color: AppColors.primary, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              step == DeliveryStep.headingToRestaurant || step == DeliveryStep.assigned
                                  ? 'Vers Restaurant : 1.2 km (5 min)'
                                  : 'Vers Client : ${currentMission.distanceKm} km (8 min)',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Header Buttons
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ScaleTap(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.textPrimary),
                        ),
                      ),
                      Row(
                        children: [
                          ScaleTap(
                            onTap: () {
                              final dest = (step == DeliveryStep.headingToRestaurant || step == DeliveryStep.assigned)
                                  ? currentMission.pickupAddress
                                  : currentMission.dropoffAddress;
                              _openGoogleMaps(dest);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.near_me_rounded, color: Color(0xFF0984E3), size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    'GPS Maps',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF0984E3),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ScaleTap(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ChatScreen(title: 'Support ChopChop Livreur'),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.chat_bubble_outline_rounded, size: 18, color: AppColors.textPrimary),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Sheet Workflow Container
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                top: MediaQuery.of(context).size.height * 0.35,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 20,
                        offset: Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Handle
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 12, bottom: 8),
                          width: 44,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),

                      // Step Sequence Breadcrumb
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Row(
                          children: [
                            _buildStepDot(1, 'Resto', step.index >= DeliveryStep.headingToRestaurant.index),
                            _buildStepLine(step.index >= DeliveryStep.atRestaurant.index),
                            _buildStepDot(2, 'Récupéré', step.index >= DeliveryStep.pickedUp.index),
                            _buildStepLine(step.index >= DeliveryStep.headingToCustomer.index),
                            _buildStepDot(3, 'Chez Client', step.index >= DeliveryStep.headingToCustomer.index),
                            _buildStepLine(step.index >= DeliveryStep.delivered.index),
                            _buildStepDot(4, 'Livré', step.index >= DeliveryStep.delivered.index),
                          ],
                        ),
                      ),
                      const Divider(height: 12, color: Color(0xFFF1F1F1)),

                      // Scrollable Details Body
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Order and Earning Banner
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Commande #${currentMission.orderId.toUpperCase()}',
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        isCash ? '💵 Paiement Espèces (Cash)' : '💳 Payé d\'avance (Wave / OM)',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: isCash ? Colors.amber.shade900 : Colors.green.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade50,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Votre Gain Net',
                                          style: GoogleFonts.poppins(fontSize: 10, color: Colors.green.shade800),
                                        ),
                                        Text(
                                          Formatters.formatFCFA(currentMission.driverEarnings),
                                          style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w800,
                                            color: Colors.green.shade800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Address Block (Pickup or Dropoff depending on step)
                              if (step == DeliveryStep.assigned ||
                                  step == DeliveryStep.headingToRestaurant ||
                                  step == DeliveryStep.atRestaurant)
                                _buildContactCard(
                                  role: 'POINT DE COLLECTE (RESTAURANT)',
                                  name: currentMission.restaurantName,
                                  address: currentMission.pickupAddress,
                                  phone: '+221 33 821 00 00',
                                  icon: Icons.storefront_rounded,
                                  color: AppColors.primary,
                                )
                              else
                                _buildContactCard(
                                  role: 'POINT DE LIVRAISON (CLIENT)',
                                  name: currentMission.customerName,
                                  address: currentMission.dropoffAddress,
                                  phone: currentMission.customerPhone,
                                  icon: Icons.person_pin_circle_rounded,
                                  color: const Color(0xFF0984E3),
                                ),

                              const SizedBox(height: 16),

                              // Order Items Breakdown
                              Text(
                                'Contenu de la commande (${currentMission.order.items.length} articles)',
                                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),

                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  children: currentMission.order.items.map((item) {
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 6.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '${item.quantity}x ${item.dish.name}',
                                            style: GoogleFonts.poppins(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Text(
                                            Formatters.formatFCFA(item.totalPrice),
                                            style: GoogleFonts.poppins(
                                              fontSize: 12,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Cash Collection breakdown if Cash Payment
                              if (isCash) ...[
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: Colors.amber.shade50,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: Colors.amber.shade200),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.payments_rounded, size: 18, color: Colors.amber.shade900),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Détail Encaissement Espèces',
                                            style: GoogleFonts.poppins(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.amber.shade900,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('Total plats (dû au restaurant) :',
                                              style: GoogleFonts.poppins(fontSize: 12, color: Colors.black87)),
                                          Text(Formatters.formatFCFA(currentMission.dishAmountToReturn),
                                              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700)),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('Frais de course (votre gain) :',
                                              style: GoogleFonts.poppins(fontSize: 12, color: Colors.black87)),
                                          Text(Formatters.formatFCFA(currentMission.driverEarnings),
                                              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700)),
                                        ],
                                      ),
                                      const Divider(height: 14),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('Montant total à réclamer au client :',
                                              style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700)),
                                          Text(
                                            Formatters.formatFCFA(
                                                currentMission.dishAmountToReturn + currentMission.driverEarnings),
                                            style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (step == DeliveryStep.headingToCustomer || step == DeliveryStep.deliveringToCustomer) ...[
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Checkbox(
                                              value: _cashReceivedFromCustomer,
                                              activeColor: Colors.green,
                                              onChanged: (val) {
                                                setState(() => _cashReceivedFromCustomer = val ?? false);
                                                if (val == true) {
                                                  context.read<DriverBloc>().add(ConfirmCashReceivedEvent(currentMission.id));
                                                }
                                              },
                                            ),
                                            Expanded(
                                              child: Text(
                                                'J\'ai bien encaissé le total en espèces auprès du client',
                                                style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                              ],
                            ],
                          ),
                        ),
                      ),

                      // Sticky Bottom Action Button
                      Container(
                        padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.of(context).padding.bottom + 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -3)),
                          ],
                        ),
                        child: _buildStepActionButton(context, currentMission),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStepDot(int num, String label, bool active) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: active ? AppColors.primary : Colors.grey.shade200,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: active
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : Text(
                    '$num',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey.shade600),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 9.5,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active ? AppColors.primary : AppColors.textMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(bool active) {
    return Expanded(
      child: Container(
        height: 3,
        color: active ? AppColors.primary : Colors.grey.shade200,
        margin: const EdgeInsets.only(bottom: 14),
      ),
    );
  }

  Widget _buildContactCard({
    required String role,
    required String name,
    required String address,
    required String phone,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role,
                  style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700, color: color),
                ),
                Text(
                  name,
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  address,
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.phone, size: 18, color: Colors.green.shade700),
            ),
            onPressed: () => _callPhone(phone),
          ),
        ],
      ),
    );
  }

  Widget _buildStepActionButton(BuildContext context, DeliveryMissionModel mission) {
    final step = mission.step;

    if (step == DeliveryStep.assigned || step == DeliveryStep.headingToRestaurant) {
      return CustomButton(
        text: '1. Je suis arrivé au restaurant',
        onPressed: () {
          context.read<DriverBloc>().add(UpdateDeliveryStep(mission.id, DeliveryStep.atRestaurant));
        },
      );
    } else if (step == DeliveryStep.atRestaurant) {
      return CustomButton(
        text: '2. Commande Récupérée & En Route Client',
        onPressed: () {
          context.read<DriverBloc>().add(UpdateDeliveryStep(mission.id, DeliveryStep.headingToCustomer));
          context.read<OrdersBloc>().add(UpdateOrderStatusEvent(
                orderId: mission.orderId,
                newStatus: OrderStatus.delivering,
              ));
        },
      );
    } else if (step == DeliveryStep.headingToCustomer) {
      return CustomButton(
        text: '3. Je suis arrivé chez le client',
        onPressed: () {
          context.read<DriverBloc>().add(UpdateDeliveryStep(mission.id, DeliveryStep.deliveringToCustomer));
        },
      );
    } else {
      // Final delivery step
      return CustomButton(
        text: '4. Confirmer la livraison terminée',
        onPressed: () {
          if (mission.isCashPayment && !_cashReceivedFromCustomer) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Veuillez cocher la confirmation d\'encaissement du cash.'),
                backgroundColor: Colors.red,
              ),
            );
            return;
          }

          context.read<DriverBloc>().add(CompleteDeliveryEvent(mission.id));
          context.read<OrdersBloc>().add(UpdateOrderStatusEvent(
                orderId: mission.orderId,
                newStatus: OrderStatus.delivered,
              ));

          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check_circle_rounded, size: 54, color: Colors.green.shade600),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Course Terminée !',
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '+${Formatters.formatFCFA(mission.driverEarnings)} ajoutés à votre portefeuille !',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.green.shade700,
                    ),
                  ),
                  if (mission.isCashPayment) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Pensez à reverser les ${Formatters.formatFCFA(mission.dishAmountToReturn)} au restaurant.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(fontSize: 11, color: Colors.amber.shade900),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  CustomButton(
                    text: 'Retour aux missions',
                    onPressed: () {
                      Navigator.pop(ctx);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      );
    }
  }
}
