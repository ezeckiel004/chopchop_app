import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../blocs/driver/driver_bloc.dart';
import '../../../blocs/driver/driver_event.dart';
import '../../../blocs/driver/driver_state.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/custom_button.dart';

class DriverWalletTab extends StatefulWidget {
  const DriverWalletTab({super.key});

  @override
  State<DriverWalletTab> createState() => _DriverWalletTabState();
}

class _DriverWalletTabState extends State<DriverWalletTab> {
  void _showWithdrawSheet(BuildContext context, double availableBalance) {
    final amountCtrl = TextEditingController(text: availableBalance.toInt().toString());
    final phoneCtrl = TextEditingController(text: '+221 77 654 32 10');
    String method = 'WAVE';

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
                'Retrait Instantané des Gains',
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              Text(
                'Virement direct vers votre compte Mobile Money',
                style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 18),

              // Provider Selector
              Row(
                children: [
                  Expanded(
                    child: ScaleTap(
                      onTap: () => setSheetState(() => method = 'WAVE'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: method == 'WAVE' ? const Color(0xFF1EA5FC).withOpacity(0.12) : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: method == 'WAVE' ? const Color(0xFF1EA5FC) : Colors.grey.shade300,
                            width: method == 'WAVE' ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.waves_rounded, color: Color(0xFF1EA5FC), size: 24),
                            const SizedBox(height: 4),
                            Text(
                              'Wave',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: const Color(0xFF1EA5FC),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ScaleTap(
                      onTap: () => setSheetState(() => method = 'ORANGE_MONEY'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: method == 'ORANGE_MONEY' ? const Color(0xFFFF6600).withOpacity(0.12) : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: method == 'ORANGE_MONEY' ? const Color(0xFFFF6600) : Colors.grey.shade300,
                            width: method == 'ORANGE_MONEY' ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.phone_android_rounded, color: Color(0xFFFF6600), size: 24),
                            const SizedBox(height: 4),
                            Text(
                              'Orange Money',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: const Color(0xFFFF6600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Montant à retirer (FCFA) *',
                  hintText: 'Ex: 10000',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 14),

              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Numéro de réception *',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 22),

              CustomButton(
                text: 'Confirmer le virement instantané',
                onPressed: () {
                  final parsed = double.tryParse(amountCtrl.text.trim()) ?? 0;
                  if (parsed <= 0 || parsed > availableBalance) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Montant invalide ou solde insuffisant.')),
                    );
                    return;
                  }

                  context.read<DriverBloc>().add(
                        RequestDriverPayoutEvent(
                          amount: parsed,
                          method: method,
                          phone: phoneCtrl.text.trim(),
                        ),
                      );

                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Virement de ${Formatters.formatFCFA(parsed)} envoyé sur votre compte $method !'),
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
    return BlocBuilder<DriverBloc, DriverState>(
      builder: (context, state) {
        final progress = (state.todayEarnings / state.dailyGoal).clamp(0.0, 1.0);
        final cashMissionsToReturn = state.missions
            .where((m) => m.isCashPayment && !m.isCashReturnedToRestaurant)
            .toList();

        final totalCashOwed = cashMissionsToReturn.fold<double>(
          0,
          (sum, m) => sum + m.dishAmountToReturn,
        );

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Portefeuille & Revenus',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Gains nets des courses et gestion du cash on delivery',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),

                // Main Balance Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E272E), Color(0xFF2C3E50)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Gains Disponibles',
                            style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.flash_on_rounded, size: 14, color: Colors.amber),
                                const SizedBox(width: 4),
                                Text(
                                  'Retrait Instantané',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        Formatters.formatFCFA(state.todayEarnings),
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Divider(color: Colors.white24),
                      const SizedBox(height: 10),

                      // Daily Goal Progress
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Objectif du jour : ${Formatters.formatFCFA(state.dailyGoal)}',
                            style: GoogleFonts.poppins(fontSize: 11.5, color: Colors.white70),
                          ),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: GoogleFonts.poppins(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: Colors.white24,
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00B894)),
                        ),
                      ),
                      const SizedBox(height: 16),

                      ScaleTap(
                        onTap: () => _showWithdrawSheet(context, state.todayEarnings),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.account_balance_wallet, color: Colors.white, size: 18),
                              const SizedBox(width: 8),
                              Text(
                                'Retirer vers Wave / Orange Money',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // Cash on Delivery Restitution Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        'Restitution Espèces Restaurants',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: totalCashOwed > 0 ? Colors.red.shade50 : Colors.green.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        totalCashOwed > 0 ? '${Formatters.formatFCFA(totalCashOwed)} dû' : 'À jour',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: totalCashOwed > 0 ? Colors.red.shade700 : Colors.green.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Espèces encaissées chez les clients pour le compte des restaurants.',
                  style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 12),

                if (cashMissionsToReturn.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle_rounded, color: Colors.green.shade600, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Toutes vos remises sont à jour',
                                style: GoogleFonts.poppins(fontSize: 13.5, fontWeight: FontWeight.w700),
                              ),
                              Text(
                                'Aucun montant d\'espèces en attente de restitution.',
                                style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  ...cashMissionsToReturn.map((m) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.amber.shade300, width: 1.2),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.amber.shade50,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.storefront_rounded, color: Colors.amber.shade900, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  m.restaurantName,
                                  style: GoogleFonts.poppins(fontSize: 13.5, fontWeight: FontWeight.w700),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'Commande #${m.orderId}',
                                  style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'À remettre : ${Formatters.formatFCFA(m.dishAmountToReturn)}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ScaleTap(
                            onTap: () {
                              context.read<DriverBloc>().add(ReturnCashToRestaurantEvent(m.id));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Remise de ${Formatters.formatFCFA(m.dishAmountToReturn)} validée auprès de ${m.restaurantName} !'),
                                  backgroundColor: Colors.green.shade700,
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.green.shade600,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'J\'ai remis',
                                style: GoogleFonts.poppins(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                const SizedBox(height: 20),

                // Recent Payout Transactions List
                Text(
                  'Historique des Virements Reçus',
                  style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),

                _buildTransactionRow('Virement Wave', 'Hier à 19:42', '+25 000 FCFA', Colors.green.shade700),
                const SizedBox(height: 10),
                _buildTransactionRow('Virement Orange Money', '18 Oct à 20:15', '+18 500 FCFA', Colors.green.shade700),
                const SizedBox(height: 10),
                _buildTransactionRow('Virement Wave', '16 Oct à 18:30', '+32 000 FCFA', Colors.green.shade700),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTransactionRow(String title, String date, String amount, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_downward_rounded, size: 16, color: Color(0xFF0984E3)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
                  Text(date, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            ],
          ),
          Text(
            amount,
            style: GoogleFonts.poppins(fontSize: 13.5, fontWeight: FontWeight.w700, color: color),
          ),
        ],
      ),
    );
  }
}
