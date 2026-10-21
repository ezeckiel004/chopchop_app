import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_event.dart';
import '../../blocs/driver/driver_bloc.dart';
import '../../blocs/driver/driver_event.dart';
import '../../blocs/driver/driver_state.dart';
import '../../core/animations/page_transitions.dart';
import '../../core/animations/scale_tap.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/delivery_model.dart';
import '../../data/models/user_model.dart';
import '../home/main_navigation_shell.dart';
import 'tabs/driver_map_tab.dart';
import 'tabs/driver_missions_tab.dart';
import 'tabs/driver_profile_tab.dart';
import 'tabs/driver_wallet_tab.dart';
import 'widgets/driver_bottom_nav.dart';

class DriverNavigationShell extends StatefulWidget {
  final int initialIndex;

  const DriverNavigationShell({super.key, this.initialIndex = 0});

  @override
  State<DriverNavigationShell> createState() => _DriverNavigationShellState();
}

class _DriverNavigationShellState extends State<DriverNavigationShell> {
  late int _currentIndex;

  final List<Widget> _screens = const [
    DriverMissionsTab(),
    DriverMapTab(),
    DriverWalletTab(),
    DriverProfileTab(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onTabSelected(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DriverBloc, DriverState>(
      builder: (context, state) {
        final activeMissionsCount = state.missions
            .where((m) => m.step != DeliveryStep.delivered && m.step != DeliveryStep.completed)
            .length;

        final cashToReturnCount = state.missions
            .where((m) => m.isCashPayment && !m.isCashReturnedToRestaurant)
            .length;

        return Scaffold(
          backgroundColor: AppColors.background,
          extendBody: true,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0.5,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ScaleTap(
                onTap: () {
                  context.read<AuthBloc>().add(SwitchRole(UserRole.client));
                  Navigator.pushAndRemoveUntil(
                    context,
                    FadeSlidePageRoute(page: const MainNavigationShell()),
                    (r) => false,
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.swap_horiz_rounded, size: 20, color: AppColors.primary),
                ),
              ),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Espace Livreur',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    ScaleTap(
                      onTap: () {
                        context.read<DriverBloc>().add(ToggleDriverOnlineStatusEvent());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: state.isOnline ? Colors.green.shade50 : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: state.isOnline ? Colors.green.shade300 : Colors.grey.shade300,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: state.isOnline ? Colors.green : Colors.grey,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              state.isOnline ? 'En ligne' : 'Pause',
                              style: GoogleFonts.poppins(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                color: state.isOnline ? Colors.green.shade800 : Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  'Mamadou Diallo • Yamaha 125',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: Icon(
                  state.isOnline ? Icons.notifications_active_rounded : Icons.notifications_off_rounded,
                  color: state.isOnline ? AppColors.primary : AppColors.textMuted,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.isOnline ? 'Prêt à recevoir les courses' : 'Alertes en pause'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ],
          ),
          body: IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
          bottomNavigationBar: DriverBottomNav(
            currentIndex: _currentIndex,
            onTap: _onTabSelected,
            activeMissionsCount: activeMissionsCount,
            cashAlertsCount: cashToReturnCount,
          ),
        );
      },
    );
  }
}
