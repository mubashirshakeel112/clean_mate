import 'package:equatable/equatable.dart';

enum LoginStatus { initial, loading, success, failure }

class LoginState extends Equatable {
  final LoginStatus status;
  final String email;
  final String password;
  final String error;

  const LoginState({
    this.status = LoginStatus.initial,
    this.email = '',
    this.password = '',
    this.error = '',
  });

  LoginState copyWith({
    LoginStatus? status,
    String? email,
    String? password,
    String? error,
  }) {
    return LoginState(
      status: status ?? this.status,
      email: email ?? this.email,
      password: password ?? this.password,
      error: error ?? this.error,
    );
  }

  bool get isFormValid => email.isNotEmpty && password.isNotEmpty;

  @override
  List<Object> get props => [status, email, password, error];
}
