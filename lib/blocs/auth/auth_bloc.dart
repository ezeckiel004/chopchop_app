import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/mock_data.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<CheckAuthEvent>(_onCheckAuth);
    on<LoginWithPhoneEvent>(_onLoginWithPhone);
    on<SwitchUserRoleEvent>(_onSwitchUserRole);
    on<LogoutEvent>(_onLogout);
  }

  void _onCheckAuth(CheckAuthEvent event, Emitter<AuthState> emit) {
    emit(Authenticated(MockData.currentUser));
  }

  Future<void> _onLoginWithPhone(LoginWithPhoneEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 600));
    MockData.currentUser = MockData.currentUser.copyWith(phone: event.phone);
    emit(Authenticated(MockData.currentUser));
  }

  void _onSwitchUserRole(SwitchUserRoleEvent event, Emitter<AuthState> emit) {
    MockData.currentUser = MockData.currentUser.copyWith(role: event.newRole);
    emit(Authenticated(MockData.currentUser));
  }

  void _onLogout(LogoutEvent event, Emitter<AuthState> emit) {
    emit(Unauthenticated());
  }
}
