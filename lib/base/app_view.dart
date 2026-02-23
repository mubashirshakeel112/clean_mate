import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/presentation/bookings/bloc/booking_bloc.dart';
import 'package:clean_mate/presentation/bookings_detail/bloc/booking_detail_bloc.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_bloc.dart';
import 'package:clean_mate/presentation/home/bloc/home_services_bloc.dart';
import 'package:clean_mate/presentation/home/cubit/category_cubit.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_bloc.dart';
import 'package:clean_mate/presentation/login/bloc/login_bloc.dart';
import 'package:clean_mate/presentation/service_detail/bloc/service_detail_bloc.dart';
import 'package:clean_mate/presentation/signup/bloc/signup_bloc.dart';
import 'package:clean_mate/presentation/splash/splash_view.dart';
import 'package:clean_mate/repository/booking_repo.dart';
import 'package:clean_mate/repository/category_repo.dart';
import 'package:clean_mate/repository/favourites_repo.dart';
import 'package:clean_mate/repository/login_repo.dart';
import 'package:clean_mate/repository/profile_repo.dart';
import 'package:clean_mate/repository/services_repo.dart';
import 'package:clean_mate/repository/signup_repo.dart';
import 'package:clean_mate/route_generator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              SignupBloc(SignupRepository(), ProfileRepository()),
        ),
        BlocProvider(create: (context) => ProfileBloc(ProfileRepository())),
        BlocProvider(
          create: (context) =>
              LoginBloc(LoginRepository(), ProfileRepository()),
        ),
        BlocProvider(
          create: (context) => HomeServicesBloc(ServicesRepository()),
        ),
        BlocProvider(
          create: (context) => ServiceDetailBloc(ServicesRepository()),
        ),
        BlocProvider(create: (context) => BookingBloc(BookingRepository())),
        BlocProvider(
          create: (context) => BookingDetailBloc(BookingRepository()),
        ),
        BlocProvider(
          create: (context) => FavouritesBloc(FavouritesRepository()),
        ),
        BlocProvider(create: (context) => CategoryCubit(CategoryRepository())),
      ],
      child: MaterialApp(
        initialRoute: SplashView.id,
        onGenerateRoute: RouteGenerator.generateRoutes,
        theme: ThemeData(scaffoldBackgroundColor: AppColors.background),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
