import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_bloc.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_event.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_state.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

class FavouritesView extends StatefulWidget {
  static const String routeName = '/favourites_view';
  const FavouritesView({super.key});

  @override
  State<FavouritesView> createState() => _FavouritesViewState();
}

class _FavouritesViewState extends State<FavouritesView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<FavouritesBloc>().add(FetchFavourites());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          PrimaryAppBar(title: 'Favourites', isBackButtonVisible: false),
          Expanded(
            child: BlocBuilder<FavouritesBloc, FavouritesState>(
              builder: (context, state) {
                if (state.status == FavouritesStatus.loading) {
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
                return state.favourites.isEmpty
                    ? Center(
                        child: Text(
                          "No favourites found",
                          style: interBold.copyWith(
                            fontSize: 18,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: state.favourites.length,
                        itemBuilder: (context, index) {
                          final favourite = state.favourites[index];
                          return GestureDetector(
                            onTap: () {
                              // Navigator.pushNamed(
                              //   context,
                              //   BookingsDetailView.id,
                              //   arguments: {
                              //     'bookingId': booking.id,
                              //     'serviceName': booking.serviceName,
                              //   },
                              // );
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
                                boxShadow: [
                                  // BoxShadow(
                                  //   color: AppColors.grey3,
                                  //   blurRadius: 1.5,
                                  //   spreadRadius: 0.4,
                                  //   offset: Offset(0.5, 1),
                                  // ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 100,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      color: AppColors.grey1,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImage(
                                        imageUrl: favourite.image ?? '',
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) => Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            Icon(
                                              Icons.error_outline,
                                              color: AppColors.error,
                                            ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          state.favourites[index].title ?? '',
                                          style: interBold.copyWith(
                                            fontSize: 18,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                        SizedBox(height: 2),
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              Strings.clockOutlined,
                                              color: AppColors.textSecondary,
                                              width: 20,
                                              height: 20,
                                            ),
                                            SizedBox(width: 5),
                                            Text(
                                              '${state.favourites[index].duration}',
                                              style: interMedium.copyWith(
                                                color: AppColors.textSecondary,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 2),
                                        Text(
                                          'RS: ${state.favourites[index].price}',
                                          style: interMedium.copyWith(
                                            color: AppColors.textSecondary,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  SvgPicture.asset(
                                    Strings.deleteOutlined,
                                    color: AppColors.error,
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
        ],
      ),
    );
  }
}
