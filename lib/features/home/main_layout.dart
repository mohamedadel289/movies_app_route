import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../profile/profile_screen.dart';
import 'bottom_nav_bar.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    Scaffold(
      body: Center(
        child: Text('Home', style: TextStyle(color: Colors.white)),
      ),
    ),
    Scaffold(
      body: Center(
        child: Text('Search', style: TextStyle(color: Colors.white)),
      ),
    ),
    Scaffold(
      body: Center(
        child: Text('Browse', style: TextStyle(color: Colors.white)),
      ),
    ),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _currentIndex,
        onItemTapped: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
