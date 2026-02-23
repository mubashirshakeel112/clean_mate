import 'package:bloc/bloc.dart';
import 'package:clean_mate/presentation/bookings_detail/bloc/booking_detail_event.dart';
import 'package:clean_mate/presentation/bookings_detail/bloc/booking_detail_state.dart';
import 'package:clean_mate/repository/booking_repo.dart';

class BookingDetailBloc extends Bloc<BookingDetailEvent, BookingDetailState> {
  final BookingRepository bookingRepository;
  BookingDetailBloc(this.bookingRepository) : super(BookingDetailState()) {
    on<FetchBookingDetailEvent>(_onFetchBookingDetail);
  }

  void _onFetchBookingDetail(
    FetchBookingDetailEvent event,
    Emitter<BookingDetailState> emit,
  ) async {
    emit(state.copyWith(status: BookingDetailStatus.loading));
    try {
      final bookingModel = await bookingRepository.getBookingById(event.bookingId);
      emit(
        state.copyWith(
          status: BookingDetailStatus.success,
          bookingModel: bookingModel,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: BookingDetailStatus.failure,
          error: e.toString(),
        ),
      );
    }
  }
}
