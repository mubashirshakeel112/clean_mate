import 'package:equatable/equatable.dart';

abstract class SignupEvent extends Equatable {
  const SignupEvent();

  @override
  List<Object> get props => [];
}


class SignupEmailChanged extends SignupEvent {
  final String email;
  const SignupEmailChanged(this.email);

  @override
  List<Object> get props => [email];
}

class SignupPhoneChanged extends SignupEvent {
  final String phone;
  const SignupPhoneChanged(this.phone);

  @override
  List<Object> get props => [phone];
}


class SignupPasswordChanged extends SignupEvent {
  final String password;
  const SignupPasswordChanged(this.password);

  @override
  List<Object> get props => [password];
}

class SignupConfirmPasswordChanged extends SignupEvent {
  final String confirmPassword;
  const SignupConfirmPasswordChanged(this.confirmPassword);

  @override
  List<Object> get props => [confirmPassword];
}

class SignupRequested extends SignupEvent {
  const SignupRequested();

  @override
  List<Object> get props => [];
}
