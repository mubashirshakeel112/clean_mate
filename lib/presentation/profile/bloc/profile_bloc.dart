import 'package:bloc/bloc.dart';
import 'package:clean_mate/domain/models/user_model.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_event.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_state.dart';
import 'package:clean_mate/repository/profile_repo.dart';
import 'package:clean_mate/services/preferences_servce.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository _profileRepository;
  ProfileBloc(this._profileRepository) : super(ProfileState()) {
    on<FetchProfile>(_onFetchProfile);
    on<FullNameChanged>(_onFullNameChanged);
    on<EmailChanged>(_onEmailChanged);
    on<PhoneChanged>(_onPhoneChanged);
    on<HouseNumberChanged>(_onHouseNumberChanged);
    on<CityChanged>(_onCityChanged);
    on<AreaChanged>(_onAreaChanged);
    on<ZipCodeChanged>(_onZipCodeChanged);
    on<UpdateProfile>(_onUpdateProfile);
    on<Logout>(_onLogout);
  }

  Future<void> _onFetchProfile(
    FetchProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        status: FetchProfileStatus.loading,
        logoutStatus: LogoutStatus.initial,
      ),
    );
    try {
      UserModel userModel = await _profileRepository.getProfile();
      emit(
        state.copyWith(
          status: FetchProfileStatus.success,
          userModel: userModel,
        ),
      );
      print(userModel.fullName);
    } catch (e) {
      emit(
        state.copyWith(error: e.toString(), status: FetchProfileStatus.failure),
      );
      throw Exception(e.toString());
    }
  }

  void _onFullNameChanged(FullNameChanged event, Emitter<ProfileState> emit) {
    emit(
      state.copyWith(
        fullName: event.fullName,
        status: FetchProfileStatus.initial,
      ),
    );
  }

  void _onEmailChanged(EmailChanged event, Emitter<ProfileState> emit) {
    emit(
      state.copyWith(email: event.email, status: FetchProfileStatus.initial),
    );
  }

  void _onPhoneChanged(PhoneChanged event, Emitter<ProfileState> emit) {
    emit(
      state.copyWith(phone: event.phone, status: FetchProfileStatus.initial),
    );
  }

  void _onHouseNumberChanged(
    HouseNumberChanged event,
    Emitter<ProfileState> emit,
  ) {
    emit(
      state.copyWith(
        houseNumber: event.houseNumber,
        status: FetchProfileStatus.initial,
      ),
    );
  }

  void _onCityChanged(CityChanged event, Emitter<ProfileState> emit) {
    emit(state.copyWith(city: event.city, status: FetchProfileStatus.initial));
  }

  void _onAreaChanged(AreaChanged event, Emitter<ProfileState> emit) {
    emit(state.copyWith(area: event.area, status: FetchProfileStatus.initial));
  }

  void _onZipCodeChanged(ZipCodeChanged event, Emitter<ProfileState> emit) {
    emit(
      state.copyWith(
        zipCode: event.zipCode,
        status: FetchProfileStatus.initial,
      ),
    );
  }

  Future<void> _onUpdateProfile(
    UpdateProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(updateProfileStatus: UpdateProfileStatus.loading));
    try {
      UserModel userModel = UserModel(
        id: state.userModel.id,
        fullName: state.fullName.isEmpty
            ? state.userModel.fullName
            : state.fullName,
        email: state.email.isEmpty ? state.userModel.email : state.email,
        phone: state.phone.isEmpty ? state.userModel.phone : state.phone,
        houseNumber: state.houseNumber.isEmpty
            ? state.userModel.houseNumber
            : state.houseNumber,
        city: state.city.isEmpty ? state.userModel.city : state.city,
        area: state.area.isEmpty ? state.userModel.area : state.area,
        zipCode: state.zipCode.isEmpty
            ? state.userModel.zipCode
            : state.zipCode,
        createdAt: state.userModel.createdAt,
      );
      bool isUpdated = await _profileRepository.updateProfile(userModel);
      if (isUpdated) {
        await PreferencesService.setUser(userModel);
        await _onFetchProfile(FetchProfile(), emit);
        emit(state.copyWith(updateProfileStatus: UpdateProfileStatus.success));
      } else {
        emit(
          state.copyWith(
            error: 'Failed to update profile',
            updateProfileStatus: UpdateProfileStatus.failure,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          error: e.toString(),
          updateProfileStatus: UpdateProfileStatus.failure,
        ),
      );
    }
  }

  void _onLogout(Logout event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(logoutStatus: LogoutStatus.loading));
    try {
      bool isLoggedOut = await _profileRepository.logout();
      if (isLoggedOut) {
        emit(state.copyWith(logoutStatus: LogoutStatus.success));
      } else {
        emit(
          state.copyWith(
            error: 'Failed to logout',
            logoutStatus: LogoutStatus.failure,
          ),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(error: e.toString(), logoutStatus: LogoutStatus.failure),
      );
    }
  }
}
