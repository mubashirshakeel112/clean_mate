import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_bloc.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_event.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_state.dart';
import 'package:clean_mate/presentation/bookings_detail/bloc/booking_detail_bloc.dart';
import 'package:clean_mate/presentation/bookings_detail/bloc/booking_detail_event.dart';
import 'package:clean_mate/presentation/bookings_detail/bloc/booking_detail_state.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class BookingsDetailView extends StatefulWidget {
  static const String id = '/bookings_detail_screen';

  final String bookingId;
  final String serviceName;

  const BookingsDetailView({
    super.key,
    required this.bookingId,
    required this.serviceName,
  });

  @override
  State<BookingsDetailView> createState() => _BookingsDetailViewState();
}

class _BookingsDetailViewState extends State<BookingsDetailView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<BookingDetailBloc>().add(
        FetchBookingDetailEvent(bookingId: widget.bookingId),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // final bool isPending = 'Pending'.toLowerCase() == "pending";

    return Scaffold(
      body: Column(
        children: [
          PrimaryAppBar(title: widget.serviceName),
          Expanded(
            child: BlocBuilder<BookingDetailBloc, BookingDetailState>(
              builder: (context, state) {
                bool isPending = state.bookingModel.status == "Pending";

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // _buildServiceImage(),
                      if (state.bookingModel.image != null &&
                          state.bookingModel.image!.trim().isNotEmpty)
                        Container(
                          height: 220,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              width: 1,
                              color: AppColors.grey3,
                            ),
                            image: DecorationImage(
                              image: NetworkImage(state.bookingModel.image!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            _buildRow(
                              Icons.person,
                              "Name",
                              state.bookingModel.userName ?? '',
                            ),
                            const Divider(),
                            _buildRow(
                              Icons.calendar_today,
                              "Date",
                              _formatDate(state.bookingModel.date ?? ''),
                            ),
                            const Divider(),
                            _buildRow(
                              Icons.access_time,
                              "Time",
                              state.bookingModel.time ?? '',
                            ),
                            const Divider(),
                            _buildRow(
                              Icons.hourglass_bottom,
                              "Status",
                              state.bookingModel.status ?? '',
                              valueColor: _getStatusColor(
                                state.bookingModel.status ?? '',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      BlocBuilder<BookingBloc, BookingState>(
                        builder: (context, state) {
                          return state.status == BookingStatus.loading
                              ? CustomLoadingButton(text: 'Cancelling...')
                              : PrimaryButton(
                                  onTap: isPending
                                      ? () {
                                          context.read<BookingBloc>().add(
                                            DeleteBookingEvent(
                                              id: widget.bookingId,
                                            ),
                                          );
                                        }
                                      : null,
                                  title: 'Cancel Booking',
                                );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(
    IconData icon,
    String title,
    String value, {
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Center(child: Icon(icon, color: AppColors.primary)),
          ),
          const SizedBox(width: 15),
          Text(
            "$title:",
            style: interMedium.copyWith(color: AppColors.textPrimary),
          ),
          const Spacer(),
          Text(
            value,
            style: interBold.copyWith(
              fontSize: 15,
              color: valueColor ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "pending":
        return Colors.orange;
      case "completed":
        return Colors.green;
      case "cancelled":
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  String _formatDate(String date) {
    if (date.isEmpty) return '';
    try {
      return DateFormat('yyyy-MM-dd').format(DateTime.parse(date));
    } catch (_) {
      return date;
    }
  }
}
