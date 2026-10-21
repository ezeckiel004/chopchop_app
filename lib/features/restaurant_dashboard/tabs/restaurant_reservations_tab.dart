import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../blocs/reservation/reservation_bloc.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../data/models/reservation_model.dart';

class RestaurantReservationsTab extends StatefulWidget {
  const RestaurantReservationsTab({super.key});

  @override
  State<RestaurantReservationsTab> createState() => _RestaurantReservationsTabState();
}

class _RestaurantReservationsTabState extends State<RestaurantReservationsTab> {
  int _selectedDateFilter = 0; // 0: Aujourd'hui, 1: Demain, 2: Toutes

  void _showAddReservationSheet(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    int guests = 2;
    String time = '20:00';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          height: MediaQuery.of(context).size.height * 0.75,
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
                  'Enregistrer une réservation directe',
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                Text(
                  'Prise au téléphone ou sur place par le serveur',
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    labelText: 'Nom du client *',
                    hintText: 'Ex: Cheikh Tidiane',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),

                TextField(
                  controller: phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Numéro de téléphone *',
                    hintText: 'Ex: +221 77 123 45 67',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        value: guests,
                        decoration: InputDecoration(
                          labelText: 'Couverts (personnes)',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        items: [1, 2, 3, 4, 5, 6, 8, 10, 12].map((n) {
                          return DropdownMenuItem(value: n, child: Text('$n personnes'));
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setSheetState(() => guests = val);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: time,
                        decoration: InputDecoration(
                          labelText: 'Heure',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        items: ['12:30', '13:00', '19:30', '20:00', '20:30', '21:00', '21:30'].map((t) {
                          return DropdownMenuItem(value: t, child: Text(t));
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setSheetState(() => time = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                TextField(
                  controller: notesCtrl,
                  decoration: InputDecoration(
                    labelText: 'Préférences ou notes (ex: Table terrasse)',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 24),

                CustomButton(
                  text: 'Confirmer la réservation',
                  onPressed: () {
                    if (nameCtrl.text.isEmpty || phoneCtrl.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Veuillez renseigner le nom et le téléphone.')),
                      );
                      return;
                    }

                    final newRes = ReservationModel(
                      id: 'res_${DateTime.now().millisecondsSinceEpoch}',
                      restaurantId: 'rest_1',
                      restaurantName: 'Le Dakar Gourmand',
                      customerName: nameCtrl.text.trim(),
                      customerPhone: phoneCtrl.text.trim(),
                      date: DateTime.now(),
                      time: time,
                      partySize: guests,
                      specialRequests: notesCtrl.text.trim().isNotEmpty ? notesCtrl.text.trim() : null,
                      status: ReservationStatus.confirmed,
                    );

                    context.read<ReservationBloc>().add(CreateReservationEvent(newRes));
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Table réservée pour ${newRes.customerName} à $time !')),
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
    return BlocBuilder<ReservationBloc, ReservationState>(
      builder: (context, state) {
        final reservations = state.reservations;
        final totalGuests = reservations.fold<int>(0, (sum, r) => sum + r.numberOfGuests);
        final confirmedCount = reservations.where((r) => r.status == ReservationStatus.confirmed).length;
        final pendingCount = reservations.where((r) => r.status == ReservationStatus.pending).length;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header & Add Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Gestion des Tables',
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                '$totalGuests couverts prévus • $confirmedCount confirmées',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          ScaleTap(
                            onTap: () => _showAddReservationSheet(context),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(20),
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
                                  const Icon(Icons.add_rounded, color: Colors.white, size: 18),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Réserver table',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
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
                          _buildKpiMini(
                            title: 'Couverts',
                            value: '$totalGuests',
                            icon: Icons.people_alt_outlined,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 10),
                          _buildKpiMini(
                            title: 'Confirmées',
                            value: '$confirmedCount',
                            icon: Icons.check_circle_outline_rounded,
                            color: Colors.green.shade600,
                          ),
                          const SizedBox(width: 10),
                          _buildKpiMini(
                            title: 'En attente',
                            value: '$pendingCount',
                            icon: Icons.hourglass_top_rounded,
                            color: Colors.orange.shade700,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Date Pills Bar
                      Row(
                        children: [
                          _buildDatePill(0, "Aujourd'hui"),
                          const SizedBox(width: 8),
                          _buildDatePill(1, 'Demain'),
                          const SizedBox(width: 8),
                          _buildDatePill(2, 'Toutes les dates'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Reservations List
              if (reservations.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.table_restaurant_rounded, size: 48, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'Aucune réservation',
                          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Les réservations prises par l\'application apparaîtront ici.',
                          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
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
                        final res = reservations[index];
                        return _buildReservationCard(context, res);
                      },
                      childCount: reservations.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildKpiMini({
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
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatePill(int index, String label) {
    final isSelected = _selectedDateFilter == index;
    return Expanded(
      child: ScaleTap(
        onTap: () => setState(() => _selectedDateFilter = index),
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
              fontSize: 11.5,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReservationCard(BuildContext context, ReservationModel res) {
    final dateStr = DateFormat('dd MMM', 'fr_FR').format(res.date);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
          // Row 1: Time, Party size, Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time_filled_rounded, size: 14, color: AppColors.primary),
                        const SizedBox(width: 4),
                        Text(
                          '${res.timeSlot} • $dateStr',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${res.numberOfGuests} pers.',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              _buildResStatusBadge(res.status),
            ],
          ),
          const SizedBox(height: 12),

          // Client row with phone
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      res.customerName,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      res.customerPhone,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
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
                  child: Icon(Icons.phone_in_talk_rounded, size: 18, color: Colors.green.shade700),
                ),
                onPressed: () => launchUrl(Uri.parse('tel:${res.customerPhone}')),
              ),
            ],
          ),

          if (res.specialRequests?.isNotEmpty == true) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF9E6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.sticky_note_2_outlined, size: 14, color: Color(0xFFB78103)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      res.specialRequests!,
                      style: GoogleFonts.poppins(
                        fontSize: 11.5,
                        color: const Color(0xFF7A5400),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),

          // Action buttons
          Row(
            children: [
              if (res.status == ReservationStatus.pending) ...[
                Expanded(
                  child: ScaleTap(
                    onTap: () {
                      context.read<ReservationBloc>().add(ConfirmReservationEvent(res.id));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Réservation confirmée !')),
                      );
                    },
                    child: Container(
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.green.shade600,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'Confirmer la réservation',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ScaleTap(
                  onTap: () {
                    context.read<ReservationBloc>().add(CancelReservationEvent(res.id));
                  },
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'Refuser',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.red.shade700,
                        ),
                      ),
                    ),
                  ),
                ),
              ] else if (res.status == ReservationStatus.confirmed) ...[
                Expanded(
                  child: ScaleTap(
                    onTap: () {
                      context.read<ReservationBloc>().add(
                            UpdateReservationStatusEvent(res.id, ReservationStatus.completed),
                          );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${res.customerName} est installé en salle !')),
                      );
                    },
                    child: Container(
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.check_rounded, color: Colors.white, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'Marquer Installé à table',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResStatusBadge(ReservationStatus status) {
    Color bg;
    Color text;
    String label;

    switch (status) {
      case ReservationStatus.pending:
        bg = Colors.orange.shade50;
        text = Colors.orange.shade800;
        label = 'En attente';
        break;
      case ReservationStatus.confirmed:
        bg = Colors.green.shade50;
        text = Colors.green.shade700;
        label = 'Confirmée';
        break;
      case ReservationStatus.cancelled:
        bg = Colors.red.shade50;
        text = Colors.red.shade700;
        label = 'Annulée';
        break;
      case ReservationStatus.completed:
        bg = Colors.blue.shade50;
        text = Colors.blue.shade700;
        label = 'Installé';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: text,
        ),
      ),
    );
  }
}
