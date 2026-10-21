import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../blocs/driver/driver_bloc.dart';
import '../../../blocs/driver/driver_event.dart';
import '../../../blocs/driver/driver_state.dart';
import '../../../core/animations/page_transitions.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/delivery_model.dart';
import '../subpages/driver_active_mission_screen.dart';

class DriverMissionsTab extends StatefulWidget {
  const DriverMissionsTab({super.key});

  @override
  State<DriverMissionsTab> createState() => _DriverMissionsTabState();
}

class _DriverMissionsTabState extends State<DriverMissionsTab> with SingleTickerProviderStateMixin {
  String _selectedFilter = 'active'; // active, available, history
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DriverBloc, DriverState>(
      builder: (context, state) {
        final activeMissions = state.missions
            .where((m) => m.step != DeliveryStep.delivered && m.step != DeliveryStep.completed)
            .toList();

        final completedMissions = state.missions
            .where((m) => m.step == DeliveryStep.delivered || m.step == DeliveryStep.completed)
            .toList();

        List<DeliveryMissionModel> displayList;
        if (_selectedFilter == 'active') {
          displayList = activeMissions;
        } else if (_selectedFilter == 'history') {
          displayList = completedMissions;
        } else {
          // Available / simulated pool
          displayList = activeMissions.where((m) => m.step == DeliveryStep.assigned).toList();
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          body: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Header & KPI strip
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Online Status & Quick Switch
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              ScaleTransition(
                                scale: _pulseAnimation,
                                child: Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: state.isOnline ? Colors.green : Colors.grey,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                state.isOnline ? 'Prêt pour livrer' : 'En pause / Hors-ligne',
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          ScaleTap(
                            onTap: () {
                              context.read<DriverBloc>().add(ToggleDriverOnlineStatusEvent());
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: state.isOnline ? Colors.green.shade50 : Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: state.isOnline ? Colors.green.shade300 : Colors.grey.shade300,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    state.isOnline ? Icons.motorcycle_rounded : Icons.pause_circle_outline_rounded,
                                    size: 16,
                                    color: state.isOnline ? Colors.green.shade700 : Colors.grey.shade700,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    state.isOnline ? 'En service' : 'Pause',
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: state.isOnline ? Colors.green.shade800 : Colors.grey.shade800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // KPI Cards
                      Row(
                        children: [
                          _buildKpiCard(
                            title: 'Gains du jour',
                            value: Formatters.formatFCFA(state.todayEarnings),
                            icon: Icons.payments_outlined,
                            color: Colors.green.shade700,
                          ),
                          const SizedBox(width: 10),
                          _buildKpiCard(
                            title: 'Courses',
                            value: '${state.todayDeliveriesCount}',
                            icon: Icons.two_wheeler_rounded,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 10),
                          _buildKpiCard(
                            title: 'Cash en main',
                            value: Formatters.formatFCFA(state.totalCashToReturn),
                            icon: Icons.account_balance_wallet_outlined,
                            color: Colors.amber.shade900,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Filter Pills
                      Row(
                        children: [
                          _buildFilterPill('active', 'En cours (${activeMissions.length})'),
                          const SizedBox(width: 8),
                          _buildFilterPill('available', 'Disponibles'),
                          const SizedBox(width: 8),
                          _buildFilterPill('history', 'Historique (${completedMissions.length})'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Missions List
              if (displayList.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.two_wheeler_rounded, size: 48, color: Colors.blue.shade600),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          _selectedFilter == 'active'
                              ? 'Aucune course en cours'
                              : _selectedFilter == 'history'
                                  ? 'Aucune course terminée'
                                  : 'En attente de nouvelles commandes',
                          style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Les notifications retentiront dès qu\'une mission est attribuée.',
                          style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final mission = displayList[index];
                        return _buildMissionCard(context, mission);
                      },
                      childCount: displayList.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildKpiCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: AppColors.textSecondary,
              ),
              maxLines: 1,
            ),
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
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(20),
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

  Widget _buildMissionCard(BuildContext context, DeliveryMissionModel mission) {
    final isCash = mission.isCashPayment;
    final isCompleted = mission.step == DeliveryStep.delivered || mission.step == DeliveryStep.completed;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: !isCompleted ? AppColors.primary.withOpacity(0.3) : Colors.transparent,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header : Order # + Distance + Payment pill
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '#${mission.orderId.toUpperCase()}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '• ${mission.distanceKm} km',
                    style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textMuted),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isCash ? Colors.amber.shade50 : Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isCash ? '💵 Cash' : '💳 Payé Wave/OM',
                  style: GoogleFonts.poppins(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: isCash ? Colors.amber.shade900 : Colors.green.shade800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Pickup point
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.storefront_rounded, size: 18, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mission.restaurantName,
                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      mission.pickupAddress,
                      style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Dropoff point
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.person_pin_circle_rounded, size: 18, color: Color(0xFF0984E3)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mission.customerName,
                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      mission.dropoffAddress,
                      style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 20, color: Color(0xFFF1F1F1)),

          // Earnings & Action
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Gain de la course :',
                    style: GoogleFonts.poppins(fontSize: 10.5, color: AppColors.textSecondary),
                  ),
                  Text(
                    Formatters.formatFCFA(mission.driverEarnings),
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.green.shade700,
                    ),
                  ),
                ],
              ),
              if (!isCompleted)
                ScaleTap(
                  onTap: () {
                    Navigator.push(
                      context,
                      FadeSlidePageRoute(
                        page: DriverActiveMissionScreen(mission: mission),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.navigation_rounded, color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          'Continuer la course',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle_rounded, color: Colors.green.shade700, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'Livrée',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.green.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
