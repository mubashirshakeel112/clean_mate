import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/domain/models/booking_model.dart';
import 'package:clean_mate/presentation/booking_success/booking_success_view.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_bloc.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_event.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_state.dart';
import 'package:clean_mate/services/preferences_servce.dart';
import 'package:clean_mate/utilities/current_user_id.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_loader.dart';
import 'package:clean_mate/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScheduleView extends StatefulWidget {
  static const String id = '/schedule_view';
  final String serviceId;
  final String serviceName;
  final String serviceImage;
  const ScheduleView({
    super.key,
    required this.serviceId,
    required this.serviceName,
    required this.serviceImage,
  });

  @override
  State<ScheduleView> createState() => _ScheduleViewState();
}

class _ScheduleViewState extends State<ScheduleView> {
  DateTime? selectedDate;
  String? selectedTime;

  final List<String> timeSlots = ["10:00", "12:00", "02:00", "04:00"];

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<BookingBloc, BookingState>(
        listener: (context, state) {
          if (state.status == BookingStatus.success) {
            Navigator.pushReplacementNamed(context, BookingSuccessView.id);
            showCustomSnackBar(
              context,
              title: 'Success',
              subtitle: 'Booking created successfully',
            );
          }
          if (state.status == BookingStatus.failure) {
            showCustomSnackBar(
              context,
              title: 'Error',
              subtitle: 'Failed to create booking',
            );
          }
        },
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PrimaryAppBar(title: widget.serviceName),
              SizedBox(height: 20),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Select Date Title
                      Text(
                        "Select Date",
                        style: interBold.copyWith(
                          fontSize: 20,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// Calendar Button
                      GestureDetector(
                        onTap: _pickDate,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 15,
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
                            //     color: Colors.black.withOpacity(0.05),
                            //     blurRadius: 8,
                            //   ),
                            // ],
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                selectedDate == null
                                    ? "Select a date"
                                    : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                                style: interMedium.copyWith(
                                  fontSize: 15,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// Select Time Title
                      Text(
                        "Select Time",
                        style: interBold.copyWith(
                          fontSize: 20,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 15),

                      /// Time Grid
                      Wrap(
                        spacing: 15,
                        runSpacing: 15,
                        children: timeSlots.map((time) {
                          return TimeSlotButton(
                            time: time,
                            isSelected: selectedTime == time,
                            onTap: () {
                              setState(() {
                                selectedTime = time;
                              });
                            },
                          );
                        }).toList(),
                      ),

                      const Spacer(),

                      state.status == BookingStatus.loading
                          ? const CustomLoadingButton(text: 'Booking...')
                          : PrimaryButton(
                              onTap: () {
                                if (selectedDate == null ||
                                    selectedTime == null) {
                                  showCustomSnackBar(
                                    context,
                                    title: 'Missing Info',
                                    subtitle: 'Date and Time are required',
                                  );
                                } else {
                                  context.read<BookingBloc>().add(
                                    CreateBookingEvent(
                                      booking: BookingModel(
                                        id: DateTime.now()
                                            .millisecondsSinceEpoch
                                            .toString(),
                                        userId: CURRENT_USER_ID,
                                        serviceId: widget.serviceId,
                                        userName: PreferencesService.getUser()
                                            .fullName,
                                        serviceName: widget.serviceName,
                                        image: widget.serviceImage,
                                        date: selectedDate.toString(),
                                        time: selectedTime!,
                                        status: 'Pending',
                                        createdAt: DateTime.now().toString(),
                                      ),
                                    ),
                                  );
                                }
                                // if (selectedDate == null || selectedTime == null) {
                                //   ScaffoldMessenger.of(context).showSnackBar(
                                //     const SnackBar(
                                //       content: Text("Please select date and time"),
                                //     ),
                                //   );
                                //   return;
                                // } else {
                                //   Navigator.pushNamed(context, BookingSuccessView.id);
                                // }
                              },
                              title: 'Confirm Booking',
                            ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class TimeSlotButton extends StatelessWidget {
  final String time;
  final bool isSelected;
  final VoidCallback onTap;

  const TimeSlotButton({
    super.key,
    required this.time,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.cardColor,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(width: 1, color: AppColors.borderColor),
          // boxShadow: [
          //   BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
          // ],
        ),
        child: Text(
          time,
          style: interMedium.copyWith(
            color: isSelected ? AppColors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
