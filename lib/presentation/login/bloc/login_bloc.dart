import 'package:bloc/bloc.dart';
import 'package:clean_mate/presentation/login/bloc/login_event.dart';
import 'package:clean_mate/presentation/login/bloc/login_state.dart';
import 'package:clean_mate/repository/login_repo.dart';
import 'package:clean_mate/repository/profile_repo.dart';
import 'package:clean_mate/services/preferences_servce.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository _loginRepository;
  final ProfileRepository _profileRepository;
  LoginBloc(this._loginRepository, this._profileRepository)
    : super(LoginState()) {
    on<LoginEmailChanged>(_onLoginEmailChanged);
    on<LoginPasswordChanged>(_onLoginPasswordChanged);
    on<Login>(_onLogin);
  }

  void _onLoginEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(email: event.email, status: LoginStatus.initial));
  }

  void _onLoginPasswordChanged(
    LoginPasswordChanged event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(password: event.password, status: LoginStatus.initial));
  }

  void _onLogin(Login event, Emitter<LoginState> emit) async {
    emit(state.copyWith(status: LoginStatus.loading));
    try {
      bool isLoggedIn = await _loginRepository.login(
        state.email,
        state.password,
      );
      if (isLoggedIn) {
        final user = await _profileRepository.getProfile();
        await PreferencesService.setUser(user);
        emit(state.copyWith(status: LoginStatus.success));
      } else {
        emit(
          state.copyWith(status: LoginStatus.failure, error: 'Login Failed'),
        );
      }
    } catch (e) {
      emit(state.copyWith(status: LoginStatus.failure, error: e.toString()));
    }
  }
}
