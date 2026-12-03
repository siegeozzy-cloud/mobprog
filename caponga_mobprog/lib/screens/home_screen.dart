import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';

// The main screen: an app bar whose title follows the selected tab,
// and a bottom navigation bar (Home, Friends, Notifications, Videos, Menu).

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    NewsFeedScreen(),
    _PlaceholderPage(icon: Icons.people, text: 'Friends'),
    NotificationScreen(),
    _PlaceholderPage(icon: Icons.ondemand_video, text: 'Videos'),
    _PlaceholderPage(icon: Icons.menu, text: 'Menu'),
  ];

  // Enhancement 2: the AppBar title changes with the selected tab.
  static const List<String> _titles = <String>[
    AppInfo.appName,
    'Friends',
    'Notifications',
    'Videos',
    'Menu',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isHome = _selectedIndex == 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isHome ? AppInfo.appName.toLowerCase() : _titles[_selectedIndex],
          style: TextStyle(
            color: isHome ? AppColors.primary : AppColors.black,
            fontSize: isHome ? 28.sp : 22.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      // Enhancement 3: more BottomNavigationBarItems.
      // type: fixed keeps all 5 labels visible with our colors.
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ondemand_video),
            label: 'Videos',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

// A simple page for tabs that are not built yet.
class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: AppColors.grey),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(color: AppColors.grey)),
        ],
      ),
    );
  }
}
