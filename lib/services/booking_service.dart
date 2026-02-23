import 'package:clean_mate/domain/models/booking_model.dart';
import 'package:clean_mate/utilities/current_user_id.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class BookingService {
  Future<bool> createBooking(BookingModel booking);
  Future<List<BookingModel>> getBookings();
  Future<BookingModel> getBookingById(String id);
  Future<bool> updateBooking(BookingModel booking);
  Future<bool> deleteBooking(String id);
}

class BookingServiceImpl implements BookingService {
  @override
  Future<bool> createBooking(BookingModel booking) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(booking.userId)
          .collection('bookings')
          .doc(booking.id)
          .set(booking.toJson());
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<BookingModel>> getBookings() async {
    try {
      final response = await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .collection('bookings')
          .get();
      return response.docs
          .map((doc) => BookingModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<BookingModel> getBookingById(String id) async {
    try {
      final response = await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .collection('bookings')
          .doc(id)
          .get();
      return BookingModel.fromJson(response.data()!);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<bool> updateBooking(BookingModel booking) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(booking.userId)
          .collection('bookings')
          .doc(booking.id)
          .update(booking.toJson());
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<bool> deleteBooking(String id) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .collection('bookings')
          .doc(id)
          .delete();
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
