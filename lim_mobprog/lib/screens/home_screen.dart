import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final PageController pageController = PageController();

  final List<String> titles = [
  APP_NAME.toLowerCase(),
  'Friends',
  'Videos',
  'Notifications',
  'Profile',
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_TEXT_COLOR_WHITE,
      appBar: AppBar(
        backgroundColor: FB_TEXT_COLOR_WHITE,
        elevation: 2,
        title: CustomText(
          text: titles[selectedIndex],
          fontSize: 25,
          color: FB_PRIMARY,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (page) {
          setState(() {
            selectedIndex = page;
          });
        },
        children: [
          NewsFeedScreen(),
          Center(
            child: Text(
              'Friends',
              style: TextStyle(fontSize: 22),
            ),
          ),
          Center(
            child: Text(
              'Videos',
              style: TextStyle(fontSize: 22),
            ),
          ),
          NotificationScreen(),
          ProfileScreen(
            name: 'Aljohn Lim',
            profileImage: 'assets/images/aljohn.jpg',
            coverImage: 'assets/images/cover.jpg',
            followers: 1200,
            following: 350,
            primaryColor: const Color(0xFF7C3AED),
            lightColor: const Color(0xFFC4B5FD),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      currentIndex: selectedIndex,
      selectedItemColor: FB_PRIMARY,
      unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });

          pageController.jumpToPage(index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Friends',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Videos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}