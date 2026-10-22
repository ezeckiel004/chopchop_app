import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';

enum OrderHistoryStatus { all, pending, preparing, ready, delivered, cancelled }
enum OrderHistoryMode { all, dineIn, takeaway, delivery }

class RestaurantHistoryScreen extends StatefulWidget {
  const RestaurantHistoryScreen({super.key});

  @override
  State<RestaurantHistoryScreen> createState() => _RestaurantHistoryScreenState();
}

class _RestaurantHistoryScreenState extends State<RestaurantHistoryScreen> {
  String _searchQuery = '';
  OrderHistoryStatus _selectedStatus = OrderHistoryStatus.all;
  OrderHistoryMode _selectedMode = OrderHistoryMode.all;

  final List<Map<String, dynamic>> _orders = [
    {
      'id': 'ord-101',
      'orderNumber': '#CHOP-4821',
      'customerName': 'Aminata Sow',
      'customerPhone': '+221 77 345 67 89',
      'status': OrderHistoryStatus.delivered,
      'mode': OrderHistoryMode.delivery,
      'createdAt': '22 Oct 2026, 12:45',
      'totalAmount': 13500,
      'paymentMethod': 'WAVE',
      'paymentStatus': 'PAID',
      'items': [
        {'name': 'Thiéboudienne Penda Mbaye', 'quantity': 2, 'price': 4500},
        {'name': 'Pastels au poisson (x6)', 'quantity': 1, 'price': 2500},
        {'name': 'Jus de Bissap Maison', 'quantity': 2, 'price': 1000},
      ],
      'deliveryAddress': 'Mermoz Pyrotechnie, Villa 45',
    },
    {
      'id': 'ord-102',
      'orderNumber': '#CHOP-4820',
      'customerName': 'Mamadou Diop',
      'customerPhone': '+221 78 555 12 34',
      'status': OrderHistoryStatus.delivered,
      'mode': OrderHistoryMode.dineIn,
      'tableNumber': 'Table 4',
      'createdAt': '22 Oct 2026, 12:20',
      'totalAmount': 8000,
      'paymentMethod': 'CASH',
      'paymentStatus': 'PAID',
      'items': [
        {'name': 'Yassa Poulet Braisé', 'quantity': 1, 'price': 5000},
        {'name': 'Alloco Pimenté', 'quantity': 1, 'price': 2000},
        {'name': 'Jus de Bouye', 'quantity': 1, 'price': 1000},
      ],
    },
    {
      'id': 'ord-103',
      'orderNumber': '#CHOP-4819',
      'customerName': 'Sophie Ndiaye',
      'customerPhone': '+221 76 111 22 33',
      'status': OrderHistoryStatus.delivered,
      'mode': OrderHistoryMode.takeaway,
      'createdAt': '22 Oct 2026, 11:50',
      'totalAmount': 6500,
      'paymentMethod': 'ORANGE_MONEY',
      'paymentStatus': 'PAID',
      'items': [
        {'name': 'Mafé au Bœuf Fumé', 'quantity': 1, 'price': 5000},
        {'name': 'Frites de Patate Douce', 'quantity': 1, 'price': 1500},
      ],
    },
    {
      'id': 'ord-104',
      'orderNumber': '#CHOP-4818',
      'customerName': 'Cheikh Sarr',
      'customerPhone': '+221 70 999 88 77',
      'status': OrderHistoryStatus.cancelled,
      'mode': OrderHistoryMode.delivery,
      'createdAt': '21 Oct 2026, 20:15',
      'totalAmount': 11000,
      'paymentMethod': 'WAVE',
      'paymentStatus': 'REFUNDED',
      'items': [
        {'name': 'Dibi d\'Agneau Grillé (500g)', 'quantity': 1, 'price': 8500},
        {'name': 'Aloko Doré', 'quantity': 1, 'price': 2500},
      ],
      'deliveryAddress': 'Almadies, Résidence Les Dunes',
    },
  ];

  List<Map<String, dynamic>> get _filteredOrders {
    return _orders.where((o) {
      if (_selectedStatus != OrderHistoryStatus.all && o['status'] != _selectedStatus) {
        return false;
      }
      if (_selectedMode != OrderHistoryMode.all && o['mode'] != _selectedMode) {
        return false;
      }
      if (_searchQuery.isNotEmpty) {
        final q = _searchQuery.toLowerCase();
        final num = (o['orderNumber'] as String).toLowerCase();
        final name = (o['customerName'] as String).toLowerCase();
        return num.contains(q) || name.contains(q);
      }
      return true;
    }).toList();
  }

  void _showTicketDialog(Map<String, dynamic> order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Ticket Caisse - ${order['orderNumber']}',
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Thermal Ticket Simulator
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFAF9F6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black12, style: BorderStyle.solid),
              ),
              child: Column(
                children: [
                  Text(
                    'CHOPCHOP RESTAURANT',
                    style: GoogleFonts.sourceCodePro(fontWeight: FontWeight.w900, fontSize: 15),
                  ),
                  Text(
                    'Dakar Plateau • Tel: +221 33 800 00 00',
                    style: GoogleFonts.sourceCodePro(fontSize: 11, color: Colors.black54),
                  ),
                  const Text('--------------------------------'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Commande: ${order['orderNumber']}', style: GoogleFonts.sourceCodePro(fontSize: 11, fontWeight: FontWeight.w700)),
                      Text(order['createdAt'], style: GoogleFonts.sourceCodePro(fontSize: 11)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Client: ${order['customerName']}', style: GoogleFonts.sourceCodePro(fontSize: 11)),
                      Text(
                        order['mode'] == OrderHistoryMode.dineIn
                            ? (order['tableNumber'] ?? 'Sur place')
                            : (order['mode'] == OrderHistoryMode.delivery ? 'Livraison' : 'À emporter'),
                        style: GoogleFonts.sourceCodePro(fontSize: 11, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const Text('--------------------------------'),
                  ...((order['items'] as List<dynamic>).map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${item['quantity']}x ${item['name']}',
                              style: GoogleFonts.sourceCodePro(fontSize: 11),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '${(item['price'] as int) * (item['quantity'] as int)} F',
                            style: GoogleFonts.sourceCodePro(fontSize: 11, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    );
                  })),
                  const Text('--------------------------------'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('TOTAL TTC', style: GoogleFonts.sourceCodePro(fontSize: 13, fontWeight: FontWeight.w900)),
                      Text('${order['totalAmount']} FCFA', style: GoogleFonts.sourceCodePro(fontSize: 14, fontWeight: FontWeight.w900)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Paiement (${order['paymentMethod']})', style: GoogleFonts.sourceCodePro(fontSize: 11)),
                      Text(order['paymentStatus'] == 'PAID' ? 'REÇU' : 'EN ATTENTE', style: GoogleFonts.sourceCodePro(fontSize: 11, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('Merci pour votre visite !', style: GoogleFonts.sourceCodePro(fontSize: 11, fontStyle: FontStyle.italic)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Ticket envoyé sur WhatsApp client !')),
                      );
                    },
                    icon: const Icon(Icons.share_rounded, size: 18),
                    label: Text('Partager', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Impression thermique Bluetooth envoyée...')),
                      );
                    },
                    icon: const Icon(Icons.print_rounded, size: 18, color: Colors.white),
                    label: Text('Imprimer Ticket', style: GoogleFonts.poppins(fontWeight: FontWeight.w700, color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredOrders;
    final totalRevenue = filtered.where((o) => o['status'] == OrderHistoryStatus.delivered).fold<int>(0, (sum, o) => sum + (o['totalAmount'] as int));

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
          'Historique des Commandes',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: Column(
        children: [
          // Search & Summary Header
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              children: [
                // Search bar
                TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Rechercher N° commande ou client...',
                    hintStyle: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
                    prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary, size: 20),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    filled: true,
                    fillColor: AppColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Status Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildStatusChip('Tout', OrderHistoryStatus.all),
                      const SizedBox(width: 8),
                      _buildStatusChip('Livrées', OrderHistoryStatus.delivered),
                      const SizedBox(width: 8),
                      _buildStatusChip('Annulées', OrderHistoryStatus.cancelled),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Total Filtered Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${filtered.length} commande(s) trouvée(s)',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  'Total: ${totalRevenue.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]} ')} F',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),

          // Orders List
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history_rounded, size: 54, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'Aucune commande ne correspond aux filtres',
                          style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final order = filtered[index];
                      return _buildOrderCard(order);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String label, OrderHistoryStatus status) {
    final isSelected = _selectedStatus == status;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => setState(() => _selectedStatus = status),
      labelStyle: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: isSelected ? Colors.white : AppColors.textPrimary,
      ),
      selectedColor: AppColors.primary,
      backgroundColor: Colors.grey.shade100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    final isDelivered = order['status'] == OrderHistoryStatus.delivered;
    final isCancelled = order['status'] == OrderHistoryStatus.cancelled;

    String modeText = 'Livraison';
    IconData modeIcon = Icons.delivery_dining_rounded;
    if (order['mode'] == OrderHistoryMode.dineIn) {
      modeText = 'Sur place (${order['tableNumber'] ?? ''})';
      modeIcon = Icons.table_restaurant_rounded;
    } else if (order['mode'] == OrderHistoryMode.takeaway) {
      modeText = 'À emporter';
      modeIcon = Icons.shopping_bag_rounded;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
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
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    order['orderNumber'],
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(modeIcon, size: 12, color: AppColors.primary),
                        const SizedBox(width: 4),
                        Text(
                          modeText,
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isDelivered ? Colors.green.shade50 : (isCancelled ? Colors.red.shade50 : Colors.amber.shade50),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isDelivered ? 'Livrée' : (isCancelled ? 'Annulée' : 'En cours'),
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isDelivered ? Colors.green.shade700 : (isCancelled ? Colors.red.shade700 : Colors.amber.shade800),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          Text(
            '${order['customerName']} • ${order['customerPhone']}',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            order['createdAt'],
            style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 10),

          // Items Preview
          ...((order['items'] as List<dynamic>).map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${item['quantity']}x ${item['name']}',
                    style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textPrimary),
                  ),
                  Text(
                    '${(item['price'] as int) * (item['quantity'] as int)} F',
                    style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                  ),
                ],
              ),
            );
          })),

          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Payé',
                    style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textSecondary),
                  ),
                  Text(
                    '${order['totalAmount']} FCFA',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              ScaleTap(
                onTap: () => _showTicketDialog(order),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.receipt_rounded, size: 16, color: AppColors.textPrimary),
                      const SizedBox(width: 6),
                      Text(
                        'Ticket Caisse',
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
        ],
      ),
    );
  }
}
