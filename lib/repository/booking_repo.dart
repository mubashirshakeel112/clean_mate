import 'package:clean_mate/domain/models/booking_model.dart';
import 'package:clean_mate/services/booking_service.dart';

class BookingRepository implements BookingService {
  final BookingServiceImpl _bookingService = BookingServiceImpl();

  @override
  Future<bool> createBooking(BookingModel booking) async {
    return await _bookingService.createBooking(booking);
  }

  @override
  Future<List<BookingModel>> getBookings() async {
    return await _bookingService.getBookings();
  }

  @override
  Future<BookingModel> getBookingById(String id) async {
    return await _bookingService.getBookingById(id);
  }

  @override
  Future<bool> updateBooking(BookingModel booking) async {
    return await _bookingService.updateBooking(booking);
  }

  @override
  Future<bool> deleteBooking(String id) async {
    return await _bookingService.deleteBooking(id);
  }
}
