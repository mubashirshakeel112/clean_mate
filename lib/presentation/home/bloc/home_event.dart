import 'package:equatable/equatable.dart';

abstract class HomeServicesEvent extends Equatable {
  const HomeServicesEvent();

  @override
  List<Object> get props => [];
}

class FetchHomeServices extends HomeServicesEvent {
  const FetchHomeServices({required this.limit});

  final int limit;

  @override
  List<Object> get props => [limit];
}
