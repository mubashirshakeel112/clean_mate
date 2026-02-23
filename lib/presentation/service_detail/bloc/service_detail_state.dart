import 'package:clean_mate/domain/models/services_model.dart';
import 'package:equatable/equatable.dart';

enum ServiceDetailStatus { initial, loading, success, failure }

class ServiceDetailState extends Equatable {
  final ServiceDetailStatus status;
  final ServicesModel service;
  final String error;

  const ServiceDetailState({
    this.status = ServiceDetailStatus.initial,
    this.service = const ServicesModel(),
    this.error = '',
  });

  ServiceDetailState copyWith({
    ServiceDetailStatus? status,
    ServicesModel? service,
    String? error,
  }) {
    return ServiceDetailState(
      status: status ?? this.status,
      service: service ?? this.service,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [status, service, error];
}
