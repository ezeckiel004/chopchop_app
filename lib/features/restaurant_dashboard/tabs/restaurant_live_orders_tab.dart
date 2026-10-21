import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../blocs/orders/orders_bloc.dart';
import '../../../blocs/orders/orders_event.dart';
import '../../../blocs/orders/orders_state.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/order_model.dart';

class RestaurantLiveOrdersTab extends StatefulWidget {
  const RestaurantLiveOrdersTab({super.key});

  @override
  State<RestaurantLiveOrdersTab> createState() =>
      _RestaurantLiveOrdersTabState();
}

class _RestaurantLiveOrdersTabState extends State<RestaurantLiveOrdersTab>
    with SingleTickerProviderStateMixin {
  String _selectedFilter = 'all'; // all, pending, preparing, ready, delivered
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _soundEnabled = true;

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

  void _showOrderDetails(BuildContext context, OrderModel order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        height: MediaQuery.of(context).size.height * 0.78,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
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
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Commande #${order.id.toUpperCase()}',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Créée le ${Formatters.formatDate(order.createdAt)}',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                _buildStatusBadge(order.status),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(color: Color(0xFFF1F1F1)),
            const SizedBox(height: 10),

            // Client Info Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black.withOpacity(0.04)),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primaryLight,
                    child: const Icon(Icons.person, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mamadou Fall',
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700, fontSize: 14),
                        ),
                        Text(
                          '+221 77 450 12 34 • Plateau, Dakar',
                          style: GoogleFonts.poppins(
                              color: AppColors.textSecondary, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.phone_in_talk_rounded,
                        color: Colors.green),
                    onPressed: () => launchUrl(Uri.parse('tel:+221774501234')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Articles commandés (${order.items.length})',
              style: GoogleFonts.poppins(
                  fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.separated(
                itemCount: order.items.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 16, color: Color(0xFFF4F4F4)),
                itemBuilder: (ctx, i) {
                  final item = order.items[i];
                  return Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            '${item.quantity}x',
                            style: GoogleFonts.poppins(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.dish.name,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            if (item.selectedOptions.isNotEmpty)
                              Text(
                                'Options: ${item.selectedOptions.join(", ")}',
                                style: GoogleFonts.poppins(
                                  color: Colors.orange.shade800,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                          ],
                        ),
                      ),
                      Text(
                        Formatters.formatFCFA(item.totalPrice),
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const Divider(color: Color(0xFFEEEEEE)),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total à encaisser :',
                    style: GoogleFonts.poppins(
                        fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    Formatters.formatFCFA(order.total),
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _buildActionButtons(context, order),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersBloc, OrdersState>(
      builder: (context, state) {
        final allOrders = state.orders;

        final pendingCount =
            allOrders.where((o) => o.status == OrderStatus.pending).length;
        final preparingCount =
            allOrders.where((o) => o.status == OrderStatus.preparing).length;
        final readyCount =
            allOrders.where((o) => o.status == OrderStatus.ready).length;

        List<OrderModel> filteredOrders = allOrders.where((o) {
          if (_selectedFilter == 'pending')
            return o.status == OrderStatus.pending;
          if (_selectedFilter == 'preparing')
            return o.status == OrderStatus.preparing;
          if (_selectedFilter == 'ready') return o.status == OrderStatus.ready;
          if (_selectedFilter == 'delivered')
            return o.status == OrderStatus.delivered;
          return o.status != OrderStatus.delivered &&
              o.status != OrderStatus.cancelled;
        }).toList();

        return Scaffold(
          backgroundColor: AppColors.background,
          body: RefreshIndicator(
            onRefresh: () async {
              context.read<OrdersBloc>().add(LoadOrdersEvent());
            },
            color: AppColors.primary,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // Live Bar Stats
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                                    decoration: const BoxDecoration(
                                      color: Colors.green,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Cuisine en direct',
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                            ScaleTap(
                              onTap: () {
                                setState(() => _soundEnabled = !_soundEnabled);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      _soundEnabled
                                          ? 'Alertes sonores activées'
                                          : 'Alertes sonores coupées',
                                    ),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border:
                                      Border.all(color: Colors.grey.shade200),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _soundEnabled
                                          ? Icons.volume_up_rounded
                                          : Icons.volume_off_rounded,
                                      size: 16,
                                      color: _soundEnabled
                                          ? AppColors.primary
                                          : AppColors.textMuted,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      _soundEnabled ? 'Son ON' : 'Mute',
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: _soundEnabled
                                            ? AppColors.primary
                                            : AppColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Mini Stat counters
                        Row(
                          children: [
                            _buildStatChip(
                              label: 'À préparer',
                              count: pendingCount,
                              color: const Color(0xFFFF5C4D),
                              active: _selectedFilter == 'pending',
                              onTap: () =>
                                  setState(() => _selectedFilter = 'pending'),
                            ),
                            const SizedBox(width: 8),
                            _buildStatChip(
                              label: 'En cuisine',
                              count: preparingCount,
                              color: const Color(0xFFFF9800),
                              active: _selectedFilter == 'preparing',
                              onTap: () =>
                                  setState(() => _selectedFilter = 'preparing'),
                            ),
                            const SizedBox(width: 8),
                            _buildStatChip(
                              label: 'Prêtes',
                              count: readyCount,
                              color: const Color(0xFF00B894),
                              active: _selectedFilter == 'ready',
                              onTap: () =>
                                  setState(() => _selectedFilter = 'ready'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Filter Pills Bar
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _buildFilterPill('all', 'Toutes en cours'),
                              const SizedBox(width: 8),
                              _buildFilterPill('pending', 'Nouvelles'),
                              const SizedBox(width: 8),
                              _buildFilterPill('preparing', 'En préparation'),
                              const SizedBox(width: 8),
                              _buildFilterPill('ready', 'Prêtes'),
                              const SizedBox(width: 8),
                              _buildFilterPill(
                                  'delivered', 'Historique livrées'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Order Cards List
                if (filteredOrders.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.soup_kitchen_rounded,
                              size: 48,
                              color: Colors.green.shade600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Aucune commande dans cet état',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Les nouvelles commandes s\'afficheront ici en temps réel.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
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
                          final order = filteredOrders[index];
                          return _buildOrderCard(context, order);
                        },
                        childCount: filteredOrders.length,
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

  Widget _buildStatChip({
    required String label,
    required int count,
    required Color color,
    required bool active,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: ScaleTap(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: active ? color.withOpacity(0.15) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: active ? color : Colors.transparent,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 8,
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                '$count',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterPill(String id, String label) {
    final isSelected = _selectedFilter == id;
    return ScaleTap(
      onTap: () => setState(() => _selectedFilter = id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, OrderModel order) {
    return ScaleTap(
      onTap: () => _showOrderDetails(context, order),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: order.status == OrderStatus.pending
                ? AppColors.primary.withOpacity(0.4)
                : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '#${order.id.toUpperCase()}',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '• Il y a 5 min',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                _buildStatusBadge(order.status),
              ],
            ),
            const SizedBox(height: 12),

            // Dishes list summary
            ...order.items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${item.quantity}x ',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                        color: AppColors.primary,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        item.dish.name,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.payments_outlined,
                        size: 14, color: Colors.grey.shade600),
                    const SizedBox(width: 4),
                    Text(
                      order.paymentMethod.name.toUpperCase(),
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                Text(
                  Formatters.formatFCFA(order.total),
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // 1-Tap Workflow Button
            _buildActionButtons(context, order),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(OrderStatus status) {
    Color bg;
    Color text;
    String label;

    switch (status) {
      case OrderStatus.pending:
        bg = Colors.red.shade50;
        text = Colors.red.shade700;
        label = 'À accepter';
        break;
      case OrderStatus.confirmed:
      case OrderStatus.preparing:
        bg = Colors.amber.shade50;
        text = Colors.amber.shade800;
        label = 'En cuisine';
        break;
      case OrderStatus.ready:
        bg = Colors.teal.shade50;
        text = Colors.teal.shade700;
        label = 'Prête';
        break;
      case OrderStatus.delivering:
      case OrderStatus.onTheWay:
        bg = Colors.blue.shade50;
        text = Colors.blue.shade700;
        label = 'En livraison';
        break;
      case OrderStatus.delivered:
        bg = Colors.green.shade50;
        text = Colors.green.shade700;
        label = 'Livrée';
        break;
      case OrderStatus.cancelled:
        bg = Colors.grey.shade100;
        text = Colors.grey.shade600;
        label = 'Annulée';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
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

  Widget _buildActionButtons(BuildContext context, OrderModel order) {
    if (order.status == OrderStatus.pending) {
      return Row(
        children: [
          Expanded(
            child: ScaleTap(
              onTap: () {
                context.read<OrdersBloc>().add(
                      UpdateOrderStatusEvent(
                        orderId: order.id,
                        newStatus: OrderStatus.preparing,
                      ),
                    );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('Commande #${order.id} acceptée en cuisine !'),
                    backgroundColor: Colors.green.shade700,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              child: Container(
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.soup_kitchen_rounded,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Accepter & Préparer',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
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
      );
    } else if (order.status == OrderStatus.preparing ||
        order.status == OrderStatus.confirmed) {
      return Row(
        children: [
          Expanded(
            child: ScaleTap(
              onTap: () {
                context.read<OrdersBloc>().add(
                      UpdateOrderStatusEvent(
                        orderId: order.id,
                        newStatus: OrderStatus.ready,
                      ),
                    );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        'Commande #${order.id} marquée prête pour expédition !'),
                    backgroundColor: Colors.teal.shade700,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              child: Container(
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.amber.shade700,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle_outline_rounded,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Marquer Plat Prêt',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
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
      );
    } else if (order.status == OrderStatus.ready) {
      return Row(
        children: [
          Expanded(
            child: ScaleTap(
              onTap: () {
                context.read<OrdersBloc>().add(
                      UpdateOrderStatusEvent(
                        orderId: order.id,
                        newStatus: OrderStatus.delivering,
                      ),
                    );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        'Commande #${order.id} remise au livreur partenaire !'),
                    backgroundColor: Colors.blue.shade700,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              child: Container(
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFF00B894),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.delivery_dining_rounded,
                        color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Remettre au Livreur',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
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
      );
    }

    return Container();
  }
}
