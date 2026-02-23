
import 'package:equatable/equatable.dart';

abstract class BookingDetailEvent extends Equatable {
  const BookingDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchBookingDetailEvent extends BookingDetailEvent {
  final String bookingId;
  const FetchBookingDetailEvent({required this.bookingId});

  @override
  List<Object> get props => [bookingId];
}
