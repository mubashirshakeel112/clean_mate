import 'package:clean_mate/domain/models/booking_model.dart';
import 'package:equatable/equatable.dart';

enum BookingStatus { initial, loading, success, failure }

enum CreateBookingStatus { initial, loading, success, failure }

class BookingState extends Equatable {
  final BookingStatus status;
  final List<BookingModel> bookings;
  final String error;

  const BookingState({
    this.status = BookingStatus.initial,
    this.bookings = const [],
    this.error = '',
  });

  BookingState copyWith({
    BookingStatus? status,
    List<BookingModel>? bookings,
    String? error,
  }) {
    return BookingState(
      status: status ?? this.status,
      bookings: bookings ?? this.bookings,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [status, bookings, error];
}
