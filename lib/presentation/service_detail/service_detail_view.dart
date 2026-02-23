import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/schedule/schedule_view.dart';
import 'package:clean_mate/presentation/service_detail/bloc/service_detail_bloc.dart';
import 'package:clean_mate/presentation/service_detail/bloc/service_detail_event.dart';
import 'package:clean_mate/presentation/service_detail/bloc/service_detail_state.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ServiceDetailView extends StatefulWidget {
  static const String id = 'service_detail_view';
  final String serviceId;

  const ServiceDetailView({super.key, required this.serviceId});

  @override
  State<ServiceDetailView> createState() => _ServiceDetailViewState();
}

class _ServiceDetailViewState extends State<ServiceDetailView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ServiceDetailBloc>().add(
        FetchServiceDetail(serviceId: widget.serviceId),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ServiceDetailBloc, ServiceDetailState>(
        builder: (context, state) {
          return state.status == ServiceDetailStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  children: [
                    /// 🔵 Image Banner
                    Stack(
                      children: [
                        Container(
                          height: 250,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(state.service.image ?? ''),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        /// Dark overlay for readability
                        Container(
                          height: 250,
                          color: Colors.black.withOpacity(0.3),
                        ),

                        /// Back Button
                        Positioned(
                          top: 50,
                          left: 20,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: CircleAvatar(
                              backgroundColor: AppColors.black.withValues(
                                alpha: 0.4,
                              ),
                              child: Icon(
                                Icons.arrow_back,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    /// 🔽 Scrollable Content
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(25),
                            topRight: Radius.circular(25),
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// 🏷 Title
                              Text(
                                state.service.title ?? '',
                                style: interBold.copyWith(
                                  color: AppColors.textPrimary,
                                  fontSize: 24,
                                ),
                              ),

                              const SizedBox(height: 8),

                              /// 📄 Description
                              Text(
                                state.service.description ?? '',
                                style: interRegular.copyWith(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                  height: 1.4,
                                ),
                              ),

                              const SizedBox(height: 15),

                              /// 💰 Price
                              Text(
                                "Rs: ${state.service.price.toString()}",
                                style: interBold.copyWith(
                                  fontSize: 20,
                                  color: AppColors.primary,
                                ),
                              ),

                              const SizedBox(height: 8),

                              /// ⏱ Duration
                              Row(
                                children: [
                                  // Icon(Icons.access_time, size: 18),
                                  SvgPicture.asset(
                                    Strings.clockOutlined,
                                    width: 20,
                                    height: 20,
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    "${state.service.duration.toString()} Minutes",
                                    style: interRegular.copyWith(
                                      fontSize: 14,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 25),

                              /// ✅ Included Services
                              Text(
                                "Included Services",
                                style: interBold.copyWith(fontSize: 18),
                              ),

                              const SizedBox(height: 15),
                              if (state.service.includedServices?.isNotEmpty ??
                                  false)
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  padding: EdgeInsets.zero,
                                  itemCount:
                                      state.service.includedServices?.length,
                                  itemBuilder: (context, index) {
                                    return _buildCheckItem(
                                      state.service.includedServices?[index] ??
                                          '',
                                    );
                                  },
                                ),

                              // _buildCheckItem("Kitchen"),
                              // _buildCheckItem("Bathroom"),
                              // _buildCheckItem("Rooms"),
                              const SizedBox(height: 25),

                              // /// 👤 Provider Section
                              // Text(
                              //   "Provider",
                              //   style: interBold.copyWith(fontSize: 18),
                              // ),

                              // const SizedBox(height: 15),

                              // Container(
                              //   padding: const EdgeInsets.all(15),
                              //   decoration: BoxDecoration(
                              //     color: Colors.white,
                              //     borderRadius: BorderRadius.circular(15),
                              //     boxShadow: [
                              //       BoxShadow(
                              //         color: Colors.black.withOpacity(0.05),
                              //         blurRadius: 8,
                              //       ),
                              //     ],
                              //   ),
                              //   child: Row(
                              //     children: [
                              //       CircleAvatar(
                              //         radius: 28,
                              //         backgroundColor: Colors.blue,
                              //         child: Icon(Icons.person, color: Colors.white),
                              //       ),
                              //       const SizedBox(width: 15),

                              //       Column(
                              //         crossAxisAlignment: CrossAxisAlignment.start,
                              //         children: [
                              //           Text(
                              //             "Ahmed Cleaning",
                              //             style: interBold.copyWith(fontSize: 16),
                              //           ),
                              //           SizedBox(height: 5),
                              //           Text(
                              //             "⭐ 4.8 (120 jobs completed)",
                              //             style: interRegular.copyWith(
                              //               fontSize: 13,
                              //               color: AppColors.textSecondary,
                              //             ),
                              //           ),
                              //         ],
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              const SizedBox(height: 40),

                              /// 🟠 Book Service Button
                              PrimaryButton(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    ScheduleView.id,
                                    arguments: {
                                      'serviceId': state.service.id,
                                      'serviceName': state.service.title,
                                      'serviceImage': state.service.image,
                                    },
                                  );
                                },
                                title: 'Book Service',
                              ),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
        },
      ),
    );
    // return Scaffold(
    //   body: SafeArea(
    //     child: Stack(
    //       children: [
    //         ListView(
    //           padding: const EdgeInsets.symmetric(horizontal: 20),
    //           children: [
    //             SizedBox(height: 20),
    //             Align(
    //               alignment: Alignment.topLeft,
    //               child: GestureDetector(
    //                 onTap: () {
    //                   Navigator.pop(context);
    //                 },
    //                 child: Icon(Icons.arrow_back),
    //               ),
    //             ),
    //             SizedBox(height: 20),
    //             Container(
    //               width: double.infinity,
    //               height: 250,
    //               decoration: BoxDecoration(color: AppColors.grey3, borderRadius: BorderRadius.circular(12)),
    //             ),
    //             SizedBox(height: 20),
    //             Text('Home Cleaning Service', style: interBold.copyWith(fontSize: 18, color: AppColors.textPrimary)),
    //             Text(
    //               'Our home cleaning service delivers thorough, detail-oriented care to keep your space fresh, sanitized, and inviting. From kitchens and bathrooms to living areas and bedrooms, we handle dusting, vacuuming, mopping, and surface disinfection with precision',
    //               style: interRegular.copyWith(fontSize: 15, color: AppColors.textSecondary),
    //             ),
    //             SizedBox(height: 10),
    //             Text('Rs 3000', style: interSemiBold.copyWith(color: AppColors.textSecondary)),
    //             Text('⏱ 2 Hours', style: interSemiBold.copyWith(color: AppColors.textSecondary)),
    //             SizedBox(height: 10),
    //             Text('Services:', style: interBold.copyWith(color: AppColors.textSecondary)),
    //             SizedBox(height: 10),
    //             Row(
    //               spacing: 15,
    //               children: [
    //                 Container(
    //                   width: 90,
    //                   height: 40,
    //                   decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
    //                   child: Center(
    //                     child: Text('Kitchen', style: interRegular.copyWith(color: AppColors.white)),
    //                   ),
    //                 ),
    //                 Container(
    //                   width: 90,
    //                   height: 40,
    //                   decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
    //                   child: Center(
    //                     child: Text('Bathroom', style: interRegular.copyWith(color: AppColors.white)),
    //                   ),
    //                 ),
    //                 Container(
    //                   width: 90,
    //                   height: 40,
    //                   decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
    //                   child: Center(
    //                     child: Text('Rooms', style: interRegular.copyWith(color: AppColors.white)),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //             SizedBox(height: 10),
    //             Text('Provider:', style: interBold.copyWith(color: AppColors.textSecondary)),
    //             SizedBox(height: 5),
    //             Text('Ahmed Cleaning', style: interMedium.copyWith(color: AppColors.textSecondary)),
    //             SizedBox(height: 5),
    //             Row(
    //               mainAxisSize: MainAxisSize.min,
    //               children: [
    //                 const Icon(Icons.star, color: Color(0xFFFFA726), size: 20),
    //                 const SizedBox(width: 4),
    //                 Text('4.8', style: interBold.copyWith(fontSize: 15, color: AppColors.textPrimary)),
    //                 const SizedBox(width: 8),
    //                 Align(
    //                   alignment: Alignment.bottomRight,
    //                   child: Text(
    //                     '(120 jobs)',
    //                     style: interMedium.copyWith(fontSize: 8, color: AppColors.textSecondary),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //             SizedBox(height: 120),
    //           ],
    //         ),
    //         Positioned(
    //           left: 20,
    //           right: 20,
    //           bottom: 20,
    //           child: PrimaryButton(onTap: () {
    //             Navigator.pushNamed(context, ScheduleView.id);
    //           }, title: 'Book Service'),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }

  Widget _buildCheckItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 10),
          Text(
            text,
            style: interRegular.copyWith(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
