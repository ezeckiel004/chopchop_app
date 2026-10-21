import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/mock_data.dart';
import '../../data/models/reservation_model.dart';

// Events
abstract class ReservationEvent extends Equatable {
  const ReservationEvent();
  @override
  List<Object?> get props => [];
}

class LoadReservationsEvent extends ReservationEvent {}

class CreateReservationEvent extends ReservationEvent {
  final ReservationModel reservation;
  const CreateReservationEvent(this.reservation);
  @override
  List<Object?> get props => [reservation];
}

typedef CreateReservation = CreateReservationEvent;

class CancelReservationEvent extends ReservationEvent {
  final String id;
  const CancelReservationEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class ConfirmReservationEvent extends ReservationEvent {
  final String id;
  const ConfirmReservationEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class UpdateReservationStatusEvent extends ReservationEvent {
  final String id;
  final ReservationStatus status;
  const UpdateReservationStatusEvent(this.id, this.status);
  @override
  List<Object?> get props => [id, status];
}

// State
class ReservationState extends Equatable {
  final List<ReservationModel> reservations;
  final bool isSuccess;

  const ReservationState({
    this.reservations = const [],
    this.isSuccess = false,
  });

  ReservationState copyWith({
    List<ReservationModel>? reservations,
    bool? isSuccess,
  }) {
    return ReservationState(
      reservations: reservations ?? this.reservations,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [reservations, isSuccess];
}

// Bloc
class ReservationBloc extends Bloc<ReservationEvent, ReservationState> {
  ReservationBloc() : super(ReservationState(reservations: MockData.mockReservations)) {
    on<LoadReservationsEvent>((event, emit) => emit(state));
    on<CreateReservationEvent>((event, emit) {
      final updated = [event.reservation, ...state.reservations];
      MockData.mockReservations.insert(0, event.reservation);
      emit(state.copyWith(reservations: updated, isSuccess: true));
    });
    on<CancelReservationEvent>((event, emit) {
      final updated = state.reservations
          .map((r) => r.id == event.id ? r.copyWith(status: ReservationStatus.cancelled) : r)
          .toList();
      emit(state.copyWith(reservations: updated));
    });
    on<ConfirmReservationEvent>((event, emit) {
      final updated = state.reservations
          .map((r) => r.id == event.id ? r.copyWith(status: ReservationStatus.confirmed) : r)
          .toList();
      emit(state.copyWith(reservations: updated));
    });
    on<UpdateReservationStatusEvent>((event, emit) {
      final updated = state.reservations
          .map((r) => r.id == event.id ? r.copyWith(status: event.status) : r)
          .toList();
      emit(state.copyWith(reservations: updated));
    });
  }
}
