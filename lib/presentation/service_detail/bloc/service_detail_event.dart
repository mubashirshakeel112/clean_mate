import 'package:equatable/equatable.dart';

abstract class ServiceDetailEvent extends Equatable {
  const ServiceDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchServiceDetail extends ServiceDetailEvent {
  final String serviceId;

  const FetchServiceDetail({required this.serviceId});

  @override
  List<Object> get props => [serviceId];
}
