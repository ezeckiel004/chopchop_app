import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_event.dart';
import '../../blocs/cart/cart_state.dart';
import '../../blocs/orders/orders_bloc.dart';
import '../../blocs/orders/orders_event.dart';
import '../../core/animations/page_transitions.dart';
import '../../core/animations/scale_tap.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/custom_button.dart';
import '../../data/models/order_model.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  OrderType _orderType = OrderType.delivery;
  PaymentMethod _paymentMethod = PaymentMethod.wave;
  final TextEditingController _addressController = TextEditingController(
    text: 'Dakar, Plateau - 12 Rue Félix Faure, Apt 4B',
  );
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _tableNumberController = TextEditingController(text: 'Table 7');
  bool _isProcessing = false;

  @override
  void dispose() {
    _addressController.dispose();
    _notesController.dispose();
    _tableNumberController.dispose();
    super.dispose();
  }

  void _processOrder(CartState state) async {
    setState(() => _isProcessing = true);

    // If mobile money, simulate transaction dialog
    if (_paymentMethod == PaymentMethod.wave ||
        _paymentMethod == PaymentMethod.orangeMoney ||
        _paymentMethod == PaymentMethod.mtnMoney ||
        _paymentMethod == PaymentMethod.moovMoney) {
      await _showMobileMoneyDialog();
    } else {
      await Future.delayed(const Duration(milliseconds: 1000));
    }

    if (!mounted) return;

    final deliveryFee = _orderType == OrderType.delivery ? 1000.0 : 0.0;
    final total = state.subtotal - state.discount + deliveryFee;

    final newOrder = OrderModel(
      id: 'ord-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      restaurantId: state.restaurantId ?? 'rest-1',
      restaurantName: state.restaurantName ?? 'Le Dakar Gourmand',
      items: List.from(state.items),
      subtotal: state.subtotal,
      deliveryFee: deliveryFee,
      discount: state.discount,
      total: total,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      deliveryAddress: _orderType == OrderType.delivery ? _addressController.text : null,
      tableNumber: _orderType == OrderType.dineIn ? _tableNumberController.text : null,
      orderType: _orderType,
      paymentMethod: _paymentMethod,
      customerNotes: _notesController.text.isNotEmpty ? _notesController.text : null,
    );

    context.read<OrdersBloc>().add(CreateOrder(newOrder));
    context.read<CartBloc>().add(ClearCart());

    setState(() => _isProcessing = false);

    Navigator.pushReplacement(
      context,
      FadeSlidePageRoute(page: OrderSuccessScreen(order: newOrder)),
    );
  }

  Future<void> _showMobileMoneyDialog() async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: _getPaymentColor(_paymentMethod).withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.phone_android_rounded,
                    color: _getPaymentColor(_paymentMethod),
                    size: 34,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Validation ${_getPaymentName(_paymentMethod)}',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Une demande d\'autorisation a été envoyée sur votre téléphone. Veuillez saisir votre code PIN secret.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                const SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
                const SizedBox(height: 20),
                ScaleTap(
                  onTap: () {
                    Navigator.of(ctx).pop();
                  },
                  child: Text(
                    'Confirmer immédiatement (Mock)',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _getPaymentColor(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.wave:
        return const Color(0xFF1DA1F2);
      case PaymentMethod.orangeMoney:
        return const Color(0xFFFF7900);
      case PaymentMethod.mtnMoney:
        return const Color(0xFFFFCC00);
      case PaymentMethod.moovMoney:
        return const Color(0xFF004F9F);
      case PaymentMethod.cash:
        return const Color(0xFF2ECC71);
      case PaymentMethod.card:
        return const Color(0xFF333333);
    }
  }

  String _getPaymentName(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.wave:
        return 'Wave';
      case PaymentMethod.orangeMoney:
        return 'Orange Money';
      case PaymentMethod.mtnMoney:
        return 'MTN MoMo';
      case PaymentMethod.moovMoney:
        return 'Moov Money';
      case PaymentMethod.cash:
        return 'Espèces';
      case PaymentMethod.card:
        return 'Carte bancaire';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ScaleTap(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 16, color: AppColors.textPrimary),
            ),
          ),
        ),
        title: Text(
          'Commander & Payer',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, cartState) {
          final deliveryFee = _orderType == OrderType.delivery ? 1000.0 : 0.0;
          final total = cartState.subtotal - cartState.discount + deliveryFee;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Order Type Selector
                Text(
                  'Mode de commande',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      _buildTypeTab('Livraison', Icons.delivery_dining_rounded, OrderType.delivery),
                      _buildTypeTab('À emporter', Icons.shopping_bag_outlined, OrderType.takeaway),
                      _buildTypeTab('Sur place (QR)', Icons.qr_code_2_rounded, OrderType.dineIn),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Location / Address Section
                if (_orderType == OrderType.delivery) ...[
                  Text(
                    'Adresse de livraison',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.location_on, color: AppColors.primary, size: 20),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _addressController,
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                  hintText: 'Votre adresse complète',
                                ),
                              ),
                            ),
                            ScaleTap(
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Position GPS mise à jour')),
                                );
                              },
                              child: const Icon(Icons.my_location, color: AppColors.primary, size: 20),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Mini Map Preview card
                        Container(
                          height: 90,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color(0xFFE8ECEF),
                            image: const DecorationImage(
                              image: NetworkImage(
                                'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=600&auto=format&fit=crop&q=80',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.pin_drop, color: AppColors.primary, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Dakar, Sénégal (GPS Actif)',
                                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ] else if (_orderType == OrderType.dineIn) ...[
                  Text(
                    'Commande sur table (QR Code)',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.table_restaurant_rounded, color: AppColors.primary, size: 24),
                        const SizedBox(width: 14),
                        Expanded(
                          child: TextField(
                            controller: _tableNumberController,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Numéro de table scannée',
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'QR Scanné ✓',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // Payment Methods
                Text(
                  'Mode de paiement',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),

                // Mobile money & methods grid/list
                _buildPaymentTile(
                  method: PaymentMethod.wave,
                  title: 'Wave Sénégal',
                  subtitle: 'Paiement sans frais instantané',
                  icon: Icons.waves_rounded,
                  badgeColor: const Color(0xFF1DA1F2),
                ),
                _buildPaymentTile(
                  method: PaymentMethod.orangeMoney,
                  title: 'Orange Money',
                  subtitle: 'Paiement par code OTP ou USSD',
                  icon: Icons.phone_android_rounded,
                  badgeColor: const Color(0xFFFF7900),
                ),
                _buildPaymentTile(
                  method: PaymentMethod.cash,
                  title: 'Espèces à la livraison',
                  subtitle: 'Payez directement le livreur',
                  icon: Icons.payments_outlined,
                  badgeColor: const Color(0xFF2ECC71),
                ),
                _buildPaymentTile(
                  method: PaymentMethod.card,
                  title: 'Carte Bancaire (Visa / Mastercard)',
                  subtitle: 'Sécurisé par Stripe / PayDunya',
                  icon: Icons.credit_card_rounded,
                  badgeColor: const Color(0xFF333333),
                ),
                const SizedBox(height: 20),

                // Instructions note
                Text(
                  'Instructions particulières (Optionnel)',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _notesController,
                    maxLines: 2,
                    style: GoogleFonts.poppins(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: 'Ex: Sans piment fort, sonner au portail gris...',
                      border: InputBorder.none,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Summary
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildSummaryRow('Sous-total plats', Formatters.formatFCFA(cartState.subtotal)),
                      const SizedBox(height: 8),
                      _buildSummaryRow(
                        'Frais de livraison',
                        deliveryFee > 0 ? Formatters.formatFCFA(deliveryFee) : 'Gratuit',
                      ),
                      if (cartState.discount > 0) ...[
                        const SizedBox(height: 8),
                        _buildSummaryRow(
                          'Remise promo',
                          '- ${Formatters.formatFCFA(cartState.discount)}',
                          color: Colors.green,
                        ),
                      ],
                      const Divider(height: 24, color: Color(0xFFF1F1F1)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total à régler',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            Formatters.formatFCFA(total),
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Confirm button
                CustomButton(
                  text: 'Valider et Payer (${Formatters.formatFCFA(total)})',
                  isLoading: _isProcessing,
                  icon: Icons.check_circle_outline,
                  onPressed: () => _processOrder(cartState),
                ),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTypeTab(String label, IconData icon, OrderType type) {
    final isSelected = _orderType == type;
    return Expanded(
      child: ScaleTap(
        onTap: () => setState(() => _orderType = type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentTile({
    required PaymentMethod method,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color badgeColor,
  }) {
    final isSelected = _paymentMethod == method;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: ScaleTap(
        onTap: () => setState(() => _paymentMethod = method),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.transparent,
              width: 1.8,
            ),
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
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: badgeColor, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 6 : 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: color ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
