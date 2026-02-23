import 'package:bloc/bloc.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_event.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_state.dart';
import 'package:clean_mate/repository/booking_repo.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository _bookingRepository;
  BookingBloc(this._bookingRepository) : super(const BookingState()) {
    on<FetchBookingsEvent>(_onFetchBookings);
    on<CreateBookingEvent>(_onCreateBooking);
    on<UpdateBookingEvent>(_onUpdateBooking);
    on<DeleteBookingEvent>(_onDeleteBooking);
  }

  Future<void> _onFetchBookings(
    FetchBookingsEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(state.copyWith(status: BookingStatus.loading));
    try {
      final bookings = await _bookingRepository.getBookings();
      emit(state.copyWith(status: BookingStatus.success, bookings: bookings));
    } catch (e) {
      emit(state.copyWith(status: BookingStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onCreateBooking(
    CreateBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(state.copyWith(status: BookingStatus.loading));
    try {
      final success = await _bookingRepository.createBooking(event.booking);
      if (success) {
        final bookings = await _bookingRepository.getBookings();
        emit(state.copyWith(status: BookingStatus.success, bookings: bookings));
      } else {
        emit(
          state.copyWith(
            status: BookingStatus.failure,
            error: 'Failed to create booking',
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(status: BookingStatus.failure, error: e.toString()));
    } finally {
      emit(state.copyWith(status: BookingStatus.initial));
    }
  }

  Future<void> _onUpdateBooking(
    UpdateBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(state.copyWith(status: BookingStatus.loading));
    try {
      final success = await _bookingRepository.updateBooking(event.booking);
      if (success) {
        final bookings = await _bookingRepository.getBookings();
        emit(state.copyWith(status: BookingStatus.success, bookings: bookings));
      } else {
        emit(
          state.copyWith(
            status: BookingStatus.failure,
            error: 'Failed to update booking',
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(status: BookingStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onDeleteBooking(
    DeleteBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    emit(state.copyWith(status: BookingStatus.loading));
    try {
      final success = await _bookingRepository.deleteBooking(event.id);
      if (success) {
        final bookings = await _bookingRepository.getBookings();
        emit(state.copyWith(status: BookingStatus.success, bookings: bookings));
      } else {
        emit(
          state.copyWith(
            status: BookingStatus.failure,
            error: 'Failed to delete booking',
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(status: BookingStatus.failure, error: e.toString()));
    }
  }
}
