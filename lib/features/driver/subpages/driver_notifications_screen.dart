import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/animations/scale_tap.dart';
import '../../../core/theme/app_colors.dart';

enum DriverNotifType { dispatch, cashAlert, payout, bonus, system }

class DriverNotificationsScreen extends StatefulWidget {
  const DriverNotificationsScreen({super.key});

  @override
  State<DriverNotificationsScreen> createState() => _DriverNotificationsScreenState();
}

class _DriverNotificationsScreenState extends State<DriverNotificationsScreen> {
  bool _filterUnreadOnly = false;

  final List<Map<String, dynamic>> _notifications = [
    {
      'id': 'drv-notif-1',
      'type': DriverNotifType.dispatch,
      'title': 'Nouvelle course disponible à 750m !',
      'message': 'Restaurant "Le Dakar Gourmand" (Plateau) ➔ Client à Fann Résidence. Gain estimé : 1 600 FCFA.',
      'time': 'Il y a 3 min',
      'isRead': false,
    },
    {
      'id': 'drv-notif-2',
      'type': DriverNotifType.bonus,
      'title': '🔥 Prime Heure de Pointe (+500 FCFA)',
      'message': 'Bonus activé ce soir de 19h30 à 22h00 sur la zone Dakar Plateau & Corniche Ouest.',
      'time': 'Il y a 25 min',
      'isRead': false,
    },
    {
      'id': 'drv-notif-3',
      'type': DriverNotifType.payout,
      'title': 'Retrait Wave de 25 000 FCFA validé',
      'message': 'Le virement instantané a été crédité sur votre compte (+221 77 654 32 10). Solde disponible mis à jour.',
      'time': 'Il y a 2h',
      'isRead': true,
    },
    {
      'id': 'drv-notif-4',
      'type': DriverNotifType.cashAlert,
      'title': 'Rappel Espèces à restituer',
      'message': 'Vous avez 18 500 FCFA en cash à remettre au restaurant lors de votre prochain passage.',
      'time': 'Il y a 4h',
      'isRead': true,
    },
    {
      'id': 'drv-notif-5',
      'type': DriverNotifType.system,
      'title': 'Badge Ponctualité débloqué 🌟',
      'message': 'Félicitations Mamadou ! Votre taux de ponctualité a atteint 99% cette semaine.',
      'time': 'Hier',
      'isRead': true,
    },
  ];

  int get _unreadCount => _notifications.where((n) => !(n['isRead'] as bool)).length;

  List<Map<String, dynamic>> get _displayed {
    if (_filterUnreadOnly) {
      return _notifications.where((n) => !(n['isRead'] as bool)).toList();
    }
    return _notifications;
  }

  void _markAllAsRead() {
    setState(() {
      for (var n in _notifications) {
        n['isRead'] = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Toutes les alertes coursier sont marquées comme lues.')),
    );
  }

  void _markAsRead(Map<String, dynamic> notif) {
    setState(() {
      notif['isRead'] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final list = _displayed;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Text(
              'Alertes & Courses',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            if (_unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_unreadCount',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: Text(
                'Tout lire',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips Row
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                _buildFilterChip('Toutes', !_filterUnreadOnly, () {
                  setState(() => _filterUnreadOnly = false);
                }),
                const SizedBox(width: 8),
                _buildFilterChip('Non lues ($_unreadCount)', _filterUnreadOnly, () {
                  setState(() => _filterUnreadOnly = true);
                }),
              ],
            ),
          ),

          // List
          Expanded(
            child: list.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.notifications_none_rounded, size: 54, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'Aucune alerte pour le moment',
                          style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: list.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final notif = list[index];
                      return _buildNotificationCard(notif);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected, VoidCallback onTap) {
    return ScaleTap(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notif) {
    final isRead = notif['isRead'] as bool;
    final type = notif['type'] as DriverNotifType;

    IconData icon;
    Color iconColor;
    Color bgColor;

    switch (type) {
      case DriverNotifType.dispatch:
        icon = Icons.two_wheeler_rounded;
        iconColor = const Color(0xFF0984E3);
        bgColor = const Color(0xFFE8F4FD);
        break;
      case DriverNotifType.bonus:
        icon = Icons.local_fire_department_rounded;
        iconColor = const Color(0xFFE17055);
        bgColor = const Color(0xFFFDEEEB);
        break;
      case DriverNotifType.payout:
        icon = Icons.account_balance_wallet_rounded;
        iconColor = Colors.green.shade700;
        bgColor = Colors.green.shade50;
        break;
      case DriverNotifType.cashAlert:
        icon = Icons.attach_money_rounded;
        iconColor = const Color(0xFFF39C12);
        bgColor = const Color(0xFFFEF5E7);
        break;
      case DriverNotifType.system:
        icon = Icons.star_rounded;
        iconColor = const Color(0xFF6C5CE7);
        bgColor = const Color(0xFFF0EDFD);
        break;
    }

    return Dismissible(
      key: Key(notif['id']),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
      ),
      onDismissed: (_) {
        setState(() => _notifications.removeWhere((n) => n['id'] == notif['id']));
      },
      child: GestureDetector(
        onTap: () {
          if (!isRead) _markAsRead(notif);
        },
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isRead ? Colors.white : const Color(0xFFFFF7F5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isRead ? Colors.black.withOpacity(0.04) : AppColors.primary.withOpacity(0.3),
              width: isRead ? 1 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            notif['title'],
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: isRead ? FontWeight.w600 : FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (!isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notif['message'],
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      notif['time'],
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
