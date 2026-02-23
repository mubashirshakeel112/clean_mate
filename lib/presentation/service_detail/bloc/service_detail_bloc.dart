import 'package:bloc/bloc.dart';
import 'package:clean_mate/presentation/service_detail/bloc/service_detail_event.dart';
import 'package:clean_mate/presentation/service_detail/bloc/service_detail_state.dart';
import 'package:clean_mate/repository/services_repo.dart';

class ServiceDetailBloc extends Bloc<ServiceDetailEvent, ServiceDetailState> {
  final ServicesRepository _serviceRepository;
  ServiceDetailBloc(this._serviceRepository) : super(ServiceDetailState()) {
    on<FetchServiceDetail>(_onFetchServiceDetail);
  }

  Future<void> _onFetchServiceDetail(
    FetchServiceDetail event,
    Emitter<ServiceDetailState> emit,
  ) async {
    emit(state.copyWith(status: ServiceDetailStatus.loading));
    try {
      final service = await _serviceRepository.getServiceById(event.serviceId);
      emit(
        state.copyWith(status: ServiceDetailStatus.success, service: service),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ServiceDetailStatus.failure,
          error: e.toString(),
        ),
      );
    }
  }
}
