import 'package:flutter/material.dart';

import 'feed_screen.dart';
import 'explore_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'create_post_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final GlobalKey<FeedScreenState> _feedKey = GlobalKey<FeedScreenState>();

  @override
  Widget build(BuildContext context) {
    final pages = [
      FeedScreen(key: _feedKey),
      const ExploreScreen(),
      const SizedBox(), // orta + butonu
      const NotificationsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) async {
          if (index == 2) {
            final result = await Navigator.push<String>(
              context,
              MaterialPageRoute(
                builder: (context) => const CreatePostScreen(),
              ),
            );

            if (result != null && result.trim().isNotEmpty) {
              _feedKey.currentState?.addPost(result.trim());
              setState(() => _currentIndex = 0); // paylaştıktan sonra feed
            }
            return;
          }

          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Feed'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Keşfet'),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle, size: 36),
            label: '',
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications), label: 'Bildirim'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
