import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/presentation/bookings/bookings_view.dart';
import 'package:clean_mate/presentation/favourites/favourites_view.dart';
import 'package:clean_mate/presentation/home/home_view.dart';
import 'package:clean_mate/presentation/profile/profile_view.dart';
import 'package:clean_mate/widgets/custom_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

class MainView extends StatefulWidget {
  static const String id = 'customer_main_view';

  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  PageController controller = PageController(initialPage: 0);
  int selectedIndex = 0;
  List<Widget> pages = [
    HomeView(),
    FavouritesView(),
    BookingsView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: CustomBottomNavigationBar(
        items: [
          NavbarItem(
            index: 0,
            selectedIndex: selectedIndex,
            selectedIcon: Strings.homeFilled,
            unSelectedIcon: Strings.homeOutlined,
            label: 'Home',
            onTap: () {
              setState(() {
                selectedIndex = 0;
              });
            },
          ),
          NavbarItem(
            index: 1,
            selectedIndex: selectedIndex,
            selectedIcon: Strings.favouritesFilled,
            unSelectedIcon: Strings.favouritesOutlined,
            label: 'Favourites',
            onTap: () {
              setState(() {
                selectedIndex = 1;
              });
            },
          ),
          NavbarItem(
            index: 2,
            selectedIndex: selectedIndex,
            selectedIcon: Strings.bookingFilled,
            unSelectedIcon: Strings.bookingOutlined,
            label: 'Bookings',
            onTap: () {
              setState(() {
                selectedIndex = 2;
              });
            },
          ),
          NavbarItem(
            index: 3,
            selectedIndex: selectedIndex,
            selectedIcon: Strings.profileFilled,
            unSelectedIcon: Strings.profileOutlined,
            label: 'Profile',
            onTap: () {
              setState(() {
                selectedIndex = 3;
              });
            },
          ),
        ],
      ),
    );
  }
}
