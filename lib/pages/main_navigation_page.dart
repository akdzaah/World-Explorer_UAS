
import 'package:flutter/material.dart';

import 'favorite_page.dart';
import 'home_page.dart';
import 'explore_page.dart';
import 'profile_page.dart';

class MainNavigationPage extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const MainNavigationPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<MainNavigationPage> createState() =>
      _MainNavigationPageState();
}

class _MainNavigationPageState
    extends State<MainNavigationPage> {
  int _currentIndex = 0;

  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color blueGray = Color(0xFFAAB8CC);

  List<Widget> get _pages => [
    const HomePage(),
    const ExplorePage(),
    const FavoritePage(),
    ProfilePage(
      isDarkMode: widget.isDarkMode,
      onThemeChanged: widget.onThemeChanged,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navyBlue,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: deepBlue,
        elevation: 0,
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        indicatorColor:
        sunsetOrange.withValues(alpha: 0.18),
        destinations: const [
          NavigationDestination(
            icon: Icon(
              Icons.home_outlined,
              color: blueGray,
            ),
            selectedIcon: Icon(
              Icons.home_rounded,
              color: sunsetOrange,
            ),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.public_outlined,
              color: blueGray,
            ),
            selectedIcon: Icon(
              Icons.public_rounded,
              color: sunsetOrange,
            ),
            label: 'Eksplorasi',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.favorite_border_rounded,
              color: blueGray,
            ),
            selectedIcon: Icon(
              Icons.favorite_rounded,
              color: sunsetOrange,
            ),
            label: 'Favorite',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.person_outline_rounded,
              color: blueGray,
            ),
            selectedIcon: Icon(
              Icons.person_rounded,
              color: sunsetOrange,
            ),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
