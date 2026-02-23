import 'package:equatable/equatable.dart';

enum SignupStatus { initial, loading, success, failure }

class SignupState extends Equatable {
  final SignupStatus status;
  final String email;
  final String phone;
  final String password;
  final String confirmPassword;
  final String error;
  const SignupState({
    this.status = SignupStatus.initial,
    this.email = '',
    this.phone = '',
    this.password = '',
    this.confirmPassword = '',
    this.error = '',
  });

  SignupState copyWith({
    SignupStatus? status,
    String? fullName,
    String? email,
    String? phone,
    String? houseNumber,
    String? street,
    String? city,
    String? area,
    String? zipCode,
    String? password,
    String? confirmPassword,
    String? error,
  }) {
    return SignupState(
      status: status ?? this.status,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      error: error ?? this.error,
    );
  }

  bool get isSignupFormValid =>
      email.isNotEmpty &&
      phone.isNotEmpty &&
      password.isNotEmpty &&
      confirmPassword.isNotEmpty;

  @override
  List<Object?> get props => [
    status,
    email,
    phone,
    password,
    confirmPassword,
    error,
  ];
}
