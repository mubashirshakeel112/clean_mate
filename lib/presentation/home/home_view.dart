import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_bloc.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_event.dart';
import 'package:clean_mate/presentation/home/bloc/home_services_bloc.dart';
import 'package:clean_mate/presentation/home/bloc/home_event.dart';
import 'package:clean_mate/presentation/home/bloc/home_state.dart';
import 'package:clean_mate/presentation/home/cubit/category_cubit.dart';
import 'package:clean_mate/presentation/home/cubit/category_state.dart';
import 'package:clean_mate/presentation/home/widgets/service_card.dart';
import 'package:clean_mate/presentation/home/widgets/services_categories.dart';
import 'package:clean_mate/presentation/services/services_view.dart';
import 'package:clean_mate/services/preferences_servce.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class HomeView extends StatefulWidget {
  static const String id = 'customer_home_view';

  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final PageController _pageController;
  double _currentPage = 0;

  String? selectedCateory = 'All';

  final List<String> categories = [
    "All",
    "Home Cleaning",
    "Floor Cleaning",
    "Dry Cleaning",
    "Glass Cleaning",
    "Door Cleaning",
    "Cloth Cleaning",
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.6);
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 0;
      });
    });
    Future.microtask(() {
      context.read<HomeServicesBloc>().add(FetchHomeServices(limit: 6));
      context.read<FavouritesBloc>().add(FetchFavourites());
      context.read<CategoryCubit>().fetchCategories();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          PreferencesService.getUser().fullName!
                              .split(' ')
                              .first[0]
                              .toUpperCase(),
                          style: interBold.copyWith(
                            color: AppColors.white,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi, ${PreferencesService.getUser().fullName?.split(' ').first} 👋',
                            style: interBold.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            'Welcome to Clean Mate',
                            style: interRegular.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppColors.primary,
                        child: SvgPicture.asset(
                          Strings.notificationFilled,
                          colorFilter: ColorFilter.mode(
                            AppColors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                CustomTextField(
                  horizontalMargin: 20,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 5),
                    child: SvgPicture.asset(
                      Strings.searchOutlined,
                      colorFilter: ColorFilter.mode(
                        AppColors.grey2,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  hintText: 'Search',
                  borderRadius: BorderRadius.circular(50),
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Services Categories',
                    style: interSemiBold.copyWith(
                      fontSize: 16,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                    if (state.status == CateegoryStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state.status == CateegoryStatus.success) {
                      return SizedBox(
                        height: 110,
                        child: ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          scrollDirection: Axis.horizontal,
                          itemCount: state.categories.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: ServicesCategories(
                                category: state.categories[index],
                              ),
                            );
                          },
                        ),
                      );
                    } else {
                      return SizedBox();
                    }
                  },
                ),

                // SizedBox(
                //   height: 100,
                //   child: SingleChildScrollView(
                //     scrollDirection: Axis.horizontal,
                //     child: Row(
                //       spacing: 15,
                //       children: categories.map((time) {
                //         return CategoryButton(
                //           time: time,
                //           isSelected: selectedCateory == time,
                //           onTap: () {
                //             setState(() {
                //               selectedCateory = time;
                //             });
                //           },
                //         );
                //       }).toList(),
                //     ),
                //   ),
                // ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Popular Services',
                        style: interSemiBold.copyWith(
                          fontSize: 16,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            ServicesView.id,
                            arguments: {
                              'categoryId': null,
                              'title': 'Popular Services',
                            },
                          );
                        },
                        child: Icon(Icons.keyboard_arrow_right_outlined),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // ── Carousel ──
            BlocBuilder<HomeServicesBloc, HomeServicesState>(
              builder: (context, state) {
                if (state.status == HomeServicesStatus.loading) {
                  return const SizedBox(
                    height: 320,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return SizedBox(
                  height: 320,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: state.services.length,
                    padEnds: true,
                    itemBuilder: (context, index) {
                      final service = state.services[index];

                      // Calculate distance from the current page
                      final double distance = (_currentPage - index)
                          .abs()
                          .clamp(0.0, 1.0);

                      // Scale: center = 1.0, neighbors = 0.85
                      final double scale = 1.0 - (distance * 0.10);

                      // Opacity: center = 1.0, neighbors = 0.7
                      final double opacity = 1.0 - (distance * 0.3);

                      return Center(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          transform: Matrix4.diagonal3Values(scale, scale, 1.0),
                          transformAlignment: Alignment.center,
                          child: Opacity(
                            opacity: opacity.clamp(0.0, 1.0),
                            child: ServiceCard(service: service),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryButton extends StatelessWidget {
  final String time;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryButton({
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
          color: isSelected ? AppColors.primary : Color(0xffF4F3EE),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(width: 1, color: Color(0xffDDDAD3)),
          boxShadow: [
            // BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
          ],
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
