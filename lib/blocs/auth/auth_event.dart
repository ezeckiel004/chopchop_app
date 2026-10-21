import 'package:equatable/equatable.dart';
import '../../data/models/user_model.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class CheckAuthEvent extends AuthEvent {}

class LoginWithPhoneEvent extends AuthEvent {
  final String phone;
  final String otp;
  const LoginWithPhoneEvent({required this.phone, required this.otp});
  @override
  List<Object?> get props => [phone, otp];
}

class SwitchUserRoleEvent extends AuthEvent {
  final UserRole newRole;
  const SwitchUserRoleEvent(this.newRole);
  @override
  List<Object?> get props => [newRole];
}

typedef SwitchRole = SwitchUserRoleEvent;

class LogoutEvent extends AuthEvent {}

typedef Logout = LogoutEvent;
