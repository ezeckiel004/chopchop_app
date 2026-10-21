import 'package:equatable/equatable.dart';
import '../../data/models/delivery_model.dart';

abstract class DriverEvent extends Equatable {
  const DriverEvent();
  @override
  List<Object?> get props => [];
}

class LoadDriverMissionsEvent extends DriverEvent {}

class AcceptMissionEvent extends DriverEvent {
  final String missionId;
  const AcceptMissionEvent(this.missionId);
  @override
  List<Object?> get props => [missionId];
}

class ConfirmCashReceivedEvent extends DriverEvent {
  final String missionId;
  const ConfirmCashReceivedEvent(this.missionId);
  @override
  List<Object?> get props => [missionId];
}

class ConfirmCashReceiptByDriver extends ConfirmCashReceivedEvent {
  const ConfirmCashReceiptByDriver(super.missionId);
}

class CompleteDeliveryEvent extends DriverEvent {
  final String missionId;
  const CompleteDeliveryEvent(this.missionId);
  @override
  List<Object?> get props => [missionId];
}

class CompleteDeliveryMission extends CompleteDeliveryEvent {
  const CompleteDeliveryMission(super.missionId);
}

class ReturnCashToRestaurantEvent extends DriverEvent {
  final String missionId;
  const ReturnCashToRestaurantEvent(this.missionId);
  @override
  List<Object?> get props => [missionId];
}

class ConfirmCashRestitution extends ReturnCashToRestaurantEvent {
  const ConfirmCashRestitution(super.missionId);
}

class UpdateDeliveryStep extends DriverEvent {
  final String missionId;
  final DeliveryStep step;
  const UpdateDeliveryStep(this.missionId, this.step);
  @override
  List<Object?> get props => [missionId, step];
}

class ToggleDriverOnlineStatusEvent extends DriverEvent {}

class RequestDriverPayoutEvent extends DriverEvent {
  final double amount;
  final String method;
  final String phone;
  const RequestDriverPayoutEvent({
    required this.amount,
    required this.method,
    required this.phone,
  });
  @override
  List<Object?> get props => [amount, method, phone];
}
