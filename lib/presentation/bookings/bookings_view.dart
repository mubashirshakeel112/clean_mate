import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_bloc.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_event.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_state.dart';
import 'package:clean_mate/presentation/bookings_detail/bookings_detail_view.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';

class BookingsView extends StatefulWidget {
  static const String id = '/bookings_view';

  const BookingsView({super.key});

  @override
  State<BookingsView> createState() => _BookingsViewState();
}

class _BookingsViewState extends State<BookingsView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<BookingBloc>().add(FetchBookingsEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          PrimaryAppBar(title: "My Bookings", isBackButtonVisible: false),

          // SizedBox(height: 20),
          Expanded(
            child: BlocBuilder<BookingBloc, BookingState>(
              builder: (context, state) {
                if (state.status == BookingStatus.loading) {
                  return ListView(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    children: List.generate(10, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: Row(
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                color: AppColors.white,
                              ),
                              SizedBox(width: 15),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 200,
                                    height: 20,
                                    color: AppColors.white,
                                  ),
                                  SizedBox(height: 8),
                                  Container(
                                    width: 150,
                                    height: 20,
                                    color: AppColors.white,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  );
                }
                return state.bookings.isEmpty
                    ? Center(
                        child: Text(
                          "No bookings found",
                          style: interBold.copyWith(
                            fontSize: 18,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: state.bookings.length,
                        itemBuilder: (context, index) {
                          final booking = state.bookings[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                BookingsDetailView.id,
                                arguments: {
                                  'bookingId': booking.id,
                                  'serviceName': booking.serviceName,
                                },
                              );
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (_) => const BookingsDetailView(
                              //       serviceName: "Home Cleaning",
                              //       provider: "Ahmed",
                              //       date: "12 Sep",
                              //       time: "10:00 AM",
                              //       status: "Pending",
                              //     ),
                              //   ),
                              // );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 120,
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              margin: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.cardColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  width: 1,
                                  color: AppColors.borderColor,
                                ),
                                // boxShadow: [
                                //   BoxShadow(
                                //     color: AppColors.grey3,
                                //     blurRadius: 1.5,
                                //     spreadRadius: 0.4,
                                //     offset: Offset(0.5, 1),
                                //   ),
                                // ],
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          booking.serviceName ?? '',
                                          style: interBold.copyWith(
                                            fontSize: 18,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                        // SizedBox(height: 5,),
                                        Text(
                                          '📅 ${formatDate(booking.date ?? '')} | ${booking.time}',
                                          style: interMedium.copyWith(
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text(
                                    booking.status ?? '',
                                    style: interBold.copyWith(
                                      fontSize: 15,
                                      color: _getStatusColor(
                                        booking.status ?? '',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
              },
            ),
          ),

          // SizedBox(height: 10),
          // Container(
          //   width: double.infinity,
          //   height: 120,
          //   padding: EdgeInsets.symmetric(horizontal: 20),
          //   margin: EdgeInsets.symmetric(horizontal: 20),
          //   decoration: BoxDecoration(
          //     color: AppColors.white,
          //     borderRadius: BorderRadius.circular(12),
          //     boxShadow: [
          //       BoxShadow(
          //         color: AppColors.grey3,
          //         blurRadius: 1.5,
          //         spreadRadius: 0.4,
          //         offset: Offset(0.5, 1),
          //       ),
          //     ],
          //   ),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Text(
          //             'Home Cleaning',
          //             style: interBold.copyWith(
          //               fontSize: 18,
          //               color: AppColors.textPrimary,
          //             ),
          //           ),
          //           // SizedBox(height: 5,),
          //           Text(
          //             '📅 12 Sep | 10:00 AM',
          //             style: interMedium.copyWith(
          //               color: AppColors.textSecondary,
          //             ),
          //           ),
          //         ],
          //       ),
          //       Text(
          //         'Accepted',
          //         style: interBold.copyWith(
          //           fontSize: 15,
          //           color: AppColors.success,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          // SizedBox(height: 10),
          // Container(
          //   width: double.infinity,
          //   height: 120,
          //   padding: EdgeInsets.symmetric(horizontal: 20),
          //   margin: EdgeInsets.symmetric(horizontal: 20),
          //   decoration: BoxDecoration(
          //     color: AppColors.white,
          //     borderRadius: BorderRadius.circular(12),
          //     boxShadow: [
          //       BoxShadow(
          //         color: AppColors.grey3,
          //         blurRadius: 1.5,
          //         spreadRadius: 0.4,
          //         offset: Offset(0.5, 1),
          //       ),
          //     ],
          //   ),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Text(
          //             'Home Cleaning',
          //             style: interBold.copyWith(
          //               fontSize: 18,
          //               color: AppColors.textPrimary,
          //             ),
          //           ),
          //           // SizedBox(height: 5,),
          //           Text(
          //             '📅 12 Sep | 10:00 AM',
          //             style: interMedium.copyWith(
          //               color: AppColors.textSecondary,
          //             ),
          //           ),
          //         ],
          //       ),
          //       Text(
          //         'Completed',
          //         style: interBold.copyWith(
          //           fontSize: 15,
          //           color: AppColors.success,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return AppColors.grey3;
      case 'Accepted':
        return AppColors.success;
      case 'Completed':
        return AppColors.success;
      case 'Cancelled':
        return AppColors.error;
      default:
        return AppColors.textSecondary;
    }
  }

  String formatDate(String date) {
    return DateFormat('yyyy-MM-dd').format(DateTime.parse(date));
  }
}
