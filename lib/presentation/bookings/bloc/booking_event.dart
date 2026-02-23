import 'package:clean_mate/domain/models/booking_model.dart';
import 'package:equatable/equatable.dart';

abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object> get props => [];
}

class FetchBookingsEvent extends BookingEvent {
  @override
  List<Object> get props => [];
}

class CreateBookingEvent extends BookingEvent {
  final BookingModel booking;
  const CreateBookingEvent({required this.booking});
  @override
  List<Object> get props => [booking];
}

class UpdateBookingEvent extends BookingEvent {
  final BookingModel booking;
  const UpdateBookingEvent({required this.booking});
  @override
  List<Object> get props => [booking];
}

class DeleteBookingEvent extends BookingEvent {
  final String id;
  const DeleteBookingEvent({required this.id});
  @override
  List<Object> get props => [id];
}
