import 'package:equatable/equatable.dart';
import 'package:clean_mate/domain/models/services_model.dart';

enum HomeServicesStatus { initial, loading, success, failure }

class HomeServicesState extends Equatable {
  final HomeServicesStatus status;
  final List<ServicesModel> services;
  final bool isLoadingMore;
  final int limit;
  final bool hasMore;
  final String error;

  const HomeServicesState({
    this.status = HomeServicesStatus.initial,
    this.services = const [],
    this.isLoadingMore = false,
    this.limit = 6,
    this.hasMore = true,
    this.error = '',
  });

  HomeServicesState copyWith({
    HomeServicesStatus? status,
    List<ServicesModel>? services,
    bool? isLoadingMore,
    int? limit,
    bool? hasMore,
    String? error,
  }) {
    return HomeServicesState(
      status: status ?? this.status,
      services: services ?? this.services,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      limit: limit ?? this.limit,
      hasMore: hasMore ?? this.hasMore,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [
    services,
    status,
    error,
    isLoadingMore,
    limit,
    hasMore,
  ];
}
