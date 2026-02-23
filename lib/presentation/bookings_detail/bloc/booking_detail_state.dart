import 'package:clean_mate/domain/models/booking_model.dart';
import 'package:equatable/equatable.dart';

enum BookingDetailStatus { initial, loading, success, failure }

class BookingDetailState extends Equatable {
  final BookingDetailStatus status;
  final BookingModel bookingModel;
  final String error;

  const BookingDetailState({
    this.status = BookingDetailStatus.initial,
    this.bookingModel = const BookingModel(),
    this.error = '',
  });

  BookingDetailState copyWith({
    BookingDetailStatus? status,
    BookingModel? bookingModel,
    String? error,
  }) {
    return BookingDetailState(
      status: status ?? this.status,
      bookingModel: bookingModel ?? this.bookingModel,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [status, bookingModel, error];
}
