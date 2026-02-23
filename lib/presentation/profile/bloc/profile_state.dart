import 'package:clean_mate/domain/models/user_model.dart';
import 'package:equatable/equatable.dart';

enum FetchProfileStatus { initial, loading, success, failure }

enum UpdateProfileStatus { initial, loading, success, failure }

enum LogoutStatus { initial, loading, success, failure }

class ProfileState extends Equatable {
  final FetchProfileStatus status;
  final UpdateProfileStatus updateProfileStatus;
  final LogoutStatus logoutStatus;
  final UserModel userModel;
  final String fullName;
  final String email;
  final String phone;
  final String houseNumber;
  final String city;
  final String area;
  final String zipCode;
  final String error;

  const ProfileState({
    this.status = FetchProfileStatus.initial,
    this.updateProfileStatus = UpdateProfileStatus.initial,
    this.logoutStatus = LogoutStatus.initial,
    this.userModel = const UserModel(),
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.houseNumber = '',
    this.city = '',
    this.area = '',
    this.zipCode = '',
    this.error = '',
  });

  ProfileState copyWith({
    FetchProfileStatus? status,
    UpdateProfileStatus? updateProfileStatus,
    LogoutStatus? logoutStatus,
    UserModel? userModel,
    String? fullName,
    String? email,
    String? phone,
    String? houseNumber,
    String? city,
    String? area,
    String? zipCode,
    String? error,
  }) {
    return ProfileState(
      status: status ?? this.status,
      updateProfileStatus: updateProfileStatus ?? this.updateProfileStatus,
      logoutStatus: logoutStatus ?? this.logoutStatus,
      userModel: userModel ?? this.userModel,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      houseNumber: houseNumber ?? this.houseNumber,
      city: city ?? this.city,
      area: area ?? this.area,
      zipCode: zipCode ?? this.zipCode,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [
    status,
    updateProfileStatus,
    logoutStatus,
    userModel,
    fullName,
    email,
    phone,
    houseNumber,
    city,
    area,
    zipCode,
    error,
  ];
}
