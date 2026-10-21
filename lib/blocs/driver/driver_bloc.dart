import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/mock_data.dart';
import '../../data/models/delivery_model.dart';
import 'driver_event.dart';
import 'driver_state.dart';

class DriverBloc extends Bloc<DriverEvent, DriverState> {
  DriverBloc() : super(DriverState(missions: MockData.mockMissions)) {
    on<LoadDriverMissionsEvent>(_onLoad);
    on<AcceptMissionEvent>(_onAccept);
    on<ConfirmCashReceivedEvent>(_onConfirmCash);
    on<CompleteDeliveryEvent>(_onCompleteDelivery);
    on<ReturnCashToRestaurantEvent>(_onReturnCash);
    on<UpdateDeliveryStep>(_onUpdateStep);
    on<ToggleDriverOnlineStatusEvent>(_onToggleOnline);
    on<RequestDriverPayoutEvent>(_onRequestPayout);
  }

  void _onLoad(LoadDriverMissionsEvent event, Emitter<DriverState> emit) {
    emit(state);
  }

  void _onToggleOnline(ToggleDriverOnlineStatusEvent event, Emitter<DriverState> emit) {
    emit(state.copyWith(isOnline: !state.isOnline));
  }

  void _onRequestPayout(RequestDriverPayoutEvent event, Emitter<DriverState> emit) {
    final newBalance = state.todayEarnings >= event.amount ? state.todayEarnings - event.amount : 0.0;
    emit(state.copyWith(todayEarnings: newBalance));
  }

  void _onAccept(AcceptMissionEvent event, Emitter<DriverState> emit) {
    final updated = state.missions.map((m) {
      if (m.id == event.missionId) {
        return m.copyWith(step: DeliveryStep.headingToRestaurant);
      }
      return m;
    }).toList();
    emit(state.copyWith(missions: updated));
  }

  void _onUpdateStep(UpdateDeliveryStep event, Emitter<DriverState> emit) {
    final updated = state.missions.map((m) {
      if (m.id == event.missionId) {
        return m.copyWith(step: event.step);
      }
      return m;
    }).toList();
    emit(state.copyWith(missions: updated));
  }

  void _onConfirmCash(ConfirmCashReceivedEvent event, Emitter<DriverState> emit) {
    final updated = state.missions.map((m) {
      if (m.id == event.missionId) {
        return m.copyWith(isCashReceivedFromCustomer: true);
      }
      return m;
    }).toList();
    emit(state.copyWith(missions: updated));
  }

  void _onCompleteDelivery(CompleteDeliveryEvent event, Emitter<DriverState> emit) {
    final updated = state.missions.map((m) {
      if (m.id == event.missionId) {
        return m.copyWith(step: DeliveryStep.delivered);
      }
      return m;
    }).toList();
    emit(state.copyWith(
      missions: updated,
      todayEarnings: state.todayEarnings + 1000.0,
      todayDeliveriesCount: state.todayDeliveriesCount + 1,
    ));
  }

  void _onReturnCash(ReturnCashToRestaurantEvent event, Emitter<DriverState> emit) {
    final updated = state.missions.map((m) {
      if (m.id == event.missionId) {
        return m.copyWith(isCashReturnedToRestaurant: true);
      }
      return m;
    }).toList();
    emit(state.copyWith(
      missions: updated,
      totalCashToReturn: (state.totalCashToReturn - 8600.0).clamp(0.0, double.infinity),
    ));
  }
}
