import 'package:equatable/equatable.dart';
import '../../data/models/delivery_model.dart';

class DriverState extends Equatable {
  final List<DeliveryMissionModel> missions;
  final double todayEarnings;
  final int todayDeliveriesCount;
  final double dailyGoal;
  final double totalCashToReturn; // Somme des prix des mets encaissés en espèces à reverser aux restaurants
  final bool isOnline;

  const DriverState({
    this.missions = const [],
    this.todayEarnings = 14000.0,
    this.todayDeliveriesCount = 7,
    this.dailyGoal = 25000.0,
    this.totalCashToReturn = 8600.0,
    this.isOnline = true,
  });

  DeliveryMissionModel? get activeMission {
    if (missions.isEmpty) return null;
    return missions.firstWhere(
      (m) => m.step != DeliveryStep.delivered && m.step != DeliveryStep.completed,
      orElse: () => missions.first,
    );
  }

  DriverState copyWith({
    List<DeliveryMissionModel>? missions,
    double? todayEarnings,
    int? todayDeliveriesCount,
    double? dailyGoal,
    double? totalCashToReturn,
    bool? isOnline,
  }) {
    return DriverState(
      missions: missions ?? this.missions,
      todayEarnings: todayEarnings ?? this.todayEarnings,
      todayDeliveriesCount: todayDeliveriesCount ?? this.todayDeliveriesCount,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      totalCashToReturn: totalCashToReturn ?? this.totalCashToReturn,
      isOnline: isOnline ?? this.isOnline,
    );
  }

  @override
  List<Object?> get props => [missions, todayEarnings, todayDeliveriesCount, dailyGoal, totalCashToReturn, isOnline];
}
