import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:clean_mate/presentation/home/bloc/home_event.dart';
import 'package:clean_mate/presentation/home/bloc/home_state.dart';
import 'package:clean_mate/repository/services_repo.dart';

class HomeServicesBloc extends Bloc<HomeServicesEvent, HomeServicesState> {
  final ServicesRepository _servicesRepository;
  HomeServicesBloc(this._servicesRepository) : super(HomeServicesState()) {
    on<FetchHomeServices>(_onFetchServices);
  }

  Future<void> _onFetchServices(
    FetchHomeServices event,
    Emitter<HomeServicesState> emit,
  ) async {
    emit(state.copyWith(status: HomeServicesStatus.loading));
    try {
      final services = await _servicesRepository.getServices();
      emit(
        state.copyWith(
          status: HomeServicesStatus.success,
          services: services,
          limit: event.limit,
          hasMore: services.length >= event.limit,
        ),
      );
    } catch (e) {
      log(e.toString());
      emit(
        state.copyWith(status: HomeServicesStatus.failure, error: e.toString()),
      );
    }
  }
}
