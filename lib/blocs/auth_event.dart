part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested(this.username, this.password);
  final String username;
  final String password;
  @override
  List<Object> get props => [username, password];
}

class AuthRegisterRequested extends AuthEvent {
  const AuthRegisterRequested(this.username, this.email, this.password);
  final String username;
  final String email;
  final String password;
  @override
  List<Object> get props => [username, email, password];
}

class AuthPinLoginRequested extends AuthEvent {
  const AuthPinLoginRequested(this.pin);
  final String pin;
  @override
  List<Object> get props => [pin];
}

class AuthBiometricLoginRequested extends AuthEvent {
  const AuthBiometricLoginRequested();
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}
