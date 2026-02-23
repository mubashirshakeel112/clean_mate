import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object> get props => [];
}

class FetchProfile extends ProfileEvent {
  const FetchProfile();

  @override
  List<Object> get props => [];
}

class FullNameChanged extends ProfileEvent {
  final String fullName;
  const FullNameChanged({required this.fullName});

  @override
  List<Object> get props => [fullName];
}

class EmailChanged extends ProfileEvent {
  final String email;
  const EmailChanged({required this.email});

  @override
  List<Object> get props => [email];
}

class PhoneChanged extends ProfileEvent {
  final String phone;
  const PhoneChanged({required this.phone});

  @override
  List<Object> get props => [phone];
}

class HouseNumberChanged extends ProfileEvent {
  final String houseNumber;
  const HouseNumberChanged({required this.houseNumber});

  @override
  List<Object> get props => [houseNumber];
}

class CityChanged extends ProfileEvent {
  final String city;
  const CityChanged({required this.city});

  @override
  List<Object> get props => [city];
}

class AreaChanged extends ProfileEvent {
  final String area;
  const AreaChanged({required this.area});

  @override
  List<Object> get props => [area];
}

class ZipCodeChanged extends ProfileEvent {
  final String zipCode;
  const ZipCodeChanged({required this.zipCode});

  @override
  List<Object> get props => [zipCode];
}

class UpdateProfile extends ProfileEvent {
  @override
  List<Object> get props => [];
}

class Logout extends ProfileEvent {
  @override
  List<Object> get props => [];
}
