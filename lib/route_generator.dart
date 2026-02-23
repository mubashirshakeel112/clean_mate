import 'package:clean_mate/presentation/address/address_view.dart';
import 'package:clean_mate/presentation/booking_success/booking_success_view.dart';
import 'package:clean_mate/presentation/bookings/bookings_view.dart';
import 'package:clean_mate/presentation/bookings_detail/bookings_detail_view.dart';
import 'package:clean_mate/presentation/home/home_view.dart';
import 'package:clean_mate/presentation/main/main_view.dart';
import 'package:clean_mate/presentation/onboardings/onboarding_view.dart';
import 'package:clean_mate/presentation/profile/edit_profile_view.dart';
import 'package:clean_mate/presentation/profile/profile_view.dart';
import 'package:clean_mate/presentation/profile_setup/profile_setup_one_view.dart';
import 'package:clean_mate/presentation/profile_setup/profile_setup_two_view.dart';
import 'package:clean_mate/presentation/schedule/schedule_view.dart';
import 'package:clean_mate/presentation/service_detail/service_detail_view.dart';
import 'package:clean_mate/presentation/forgot/forgot_password_view.dart';
import 'package:clean_mate/presentation/login/login_view.dart';
import 'package:clean_mate/presentation/about/about_app.dart';
import 'package:clean_mate/presentation/services/services_view.dart';
import 'package:clean_mate/presentation/signup/signup_view.dart';
import 'package:clean_mate/presentation/splash/splash_view.dart';
import 'package:clean_mate/presentation/support/support_view.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case SplashView.id:
        return MaterialPageRoute(builder: (_) => SplashView());
      case OnboardingView.id:
        return MaterialPageRoute(builder: (_) => OnboardingView());
      case LoginView.id:
        return MaterialPageRoute(builder: (_) => LoginView());
      case SignupView.id:
        return MaterialPageRoute(builder: (_) => SignupView());
      case ForgotPasswordView.id:
        return MaterialPageRoute(builder: (_) => ForgotPasswordView());
      // case RoleSelectionView.id:
      //   return MaterialPageRoute(builder: (_) => RoleSelectionView());
      case HomeView.id:
        return MaterialPageRoute(builder: (_) => HomeView());
      case MainView.id:
        return MaterialPageRoute(builder: (_) => MainView());
      case ServiceDetailView.id:
        final args = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ServiceDetailView(serviceId: args),
        );
      case BookingsView.id:
        return MaterialPageRoute(builder: (_) => BookingsView());
      case BookingsDetailView.id:
        final args = settings.arguments as Map<String, String?>;
        return MaterialPageRoute(
          builder: (_) => BookingsDetailView(
            bookingId: args['bookingId']!,
            serviceName: args['serviceName']!,
          ),
        );
      case ScheduleView.id:
        final args = settings.arguments as Map<String, String?>;
        return MaterialPageRoute(
          builder: (_) => ScheduleView(
            serviceId: args['serviceId']!,
            serviceName: args['serviceName']!,
            serviceImage: args['serviceImage']!,
          ),
        );
      case ProfileSetupOneView.id:
        return MaterialPageRoute(builder: (_) => ProfileSetupOneView());
      case ProfileSetupTwoView.id:
        return MaterialPageRoute(builder: (_) => ProfileSetupTwoView());
      case BookingSuccessView.id:
        return MaterialPageRoute(builder: (_) => BookingSuccessView());
      case ProfileView.id:
        return MaterialPageRoute(builder: (_) => ProfileView());
      case AboutApp.id:
        return MaterialPageRoute(builder: (_) => const AboutApp());
      case ServicesView.id:
        final args = settings.arguments as Map<String, String?>;
        return MaterialPageRoute(
          builder: (_) => ServicesView(
            categoryId: args['categoryId'],
            title: args['title']!,
          ),
        );
      case EditProfileView.id:
        return MaterialPageRoute(builder: (_) => const EditProfileView());
      case SupportView.id:
        return MaterialPageRoute(builder: (_) => const SupportView());
      case AddressView.id:
        return MaterialPageRoute(builder: (_) => const AddressView());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (context) => Scaffold(appBar: AppBar(title: Text('Error'))),
    );
  }
}
