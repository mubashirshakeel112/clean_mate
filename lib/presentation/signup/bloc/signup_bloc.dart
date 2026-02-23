import 'package:bloc/bloc.dart';
import 'package:clean_mate/domain/models/user_model.dart';
import 'package:clean_mate/presentation/signup/bloc/signup_event.dart';
import 'package:clean_mate/presentation/signup/bloc/signup_state.dart';
import 'package:clean_mate/repository/profile_repo.dart';
import 'package:clean_mate/repository/signup_repo.dart';
import 'package:clean_mate/utilities/current_user_id.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final SignupRepository _signupRepository;
  final ProfileRepository _profileRepository;
  SignupBloc(this._signupRepository, this._profileRepository)
    : super(const SignupState()) {
    on<SignupEmailChanged>(_onEmailChanged);
    on<SignupPhoneChanged>(_onPhoneChanged);
    on<SignupPasswordChanged>(_onPasswordChanged);
    on<SignupConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<SignupRequested>(_onSignupRequested);
  }

  void _onEmailChanged(SignupEmailChanged event, Emitter<SignupState> emit) {
    emit(state.copyWith(email: event.email, status: SignupStatus.initial));
  }

  void _onPhoneChanged(SignupPhoneChanged event, Emitter<SignupState> emit) {
    emit(state.copyWith(phone: event.phone, status: SignupStatus.initial));
  }

  void _onPasswordChanged(
    SignupPasswordChanged event,
    Emitter<SignupState> emit,
  ) {
    emit(
      state.copyWith(password: event.password, status: SignupStatus.initial),
    );
  }

  void _onConfirmPasswordChanged(
    SignupConfirmPasswordChanged event,
    Emitter<SignupState> emit,
  ) {
    emit(
      state.copyWith(
        confirmPassword: event.confirmPassword,
        status: SignupStatus.initial,
      ),
    );
  }

  void _onSignupRequested(
    SignupRequested event,
    Emitter<SignupState> emit,
  ) async {
    emit(state.copyWith(status: SignupStatus.loading));
    try {
      bool isSignup = await _signupRepository.signup(
        state.email,
        state.password,
      );
      if (isSignup) {
        UserModel userModel = UserModel(
          id: CURRENT_USER_ID,
          email: state.email,
          phone: state.phone,
          createdAt: DateTime.now(),
        );
        await _profileRepository.createProfile(userModel);
        emit(state.copyWith(status: SignupStatus.success));
      } else {
        emit(
          state.copyWith(
            status: SignupStatus.failure,
            error: 'Failed to signup',
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(status: SignupStatus.failure, error: e.toString()));
    }
  }
}
