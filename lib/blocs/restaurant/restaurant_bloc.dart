import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/mock_data.dart';
import 'restaurant_event.dart';
import 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  RestaurantBloc()
      : super(RestaurantState(
          currentRestaurant: MockData.restaurants.first,
          dishes: MockData.dishes,
          activeTemplateId: MockData.restaurants.first.templateId,
        )) {
    on<LoadRestaurantDataEvent>(_onLoad);
    on<ToggleDishAvailabilityEvent>(_onToggleAvailability);
    on<AddDishEvent>(_onAddDish);
    on<DeleteDishEvent>(_onDeleteDish);
    on<UpdateRestaurantTemplateEvent>(_onUpdateTemplate);
    on<SettleCashDeliveryEvent>(_onSettleCash);
    on<ToggleRestaurantOpenStatusEvent>(_onToggleOpenStatus);
  }

  void _onLoad(LoadRestaurantDataEvent event, Emitter<RestaurantState> emit) {
    emit(state);
  }

  void _onToggleOpenStatus(ToggleRestaurantOpenStatusEvent event, Emitter<RestaurantState> emit) {
    emit(state.copyWith(isOpen: !state.isOpen));
  }

  void _onToggleAvailability(ToggleDishAvailabilityEvent event, Emitter<RestaurantState> emit) {
    final updated = state.dishes.map((d) {
      if (d.id == event.dishId) {
        return d.copyWith(isAvailable: !d.isAvailable);
      }
      return d;
    }).toList();
    emit(state.copyWith(dishes: updated));
  }

  void _onAddDish(AddDishEvent event, Emitter<RestaurantState> emit) {
    emit(state.copyWith(dishes: [event.dish, ...state.dishes]));
  }

  void _onDeleteDish(DeleteDishEvent event, Emitter<RestaurantState> emit) {
    final updated = state.dishes.where((d) => d.id != event.dishId).toList();
    emit(state.copyWith(dishes: updated));
  }

  void _onUpdateTemplate(UpdateRestaurantTemplateEvent event, Emitter<RestaurantState> emit) {
    emit(state.copyWith(activeTemplateId: event.templateId));
  }

  void _onSettleCash(SettleCashDeliveryEvent event, Emitter<RestaurantState> emit) {
    // Cash settled by driver to restaurant
    emit(state.copyWith(todayRevenue: state.todayRevenue + 8600.0));
  }
}
