import 'package:flutter/material.dart';
import 'package:bix/features/feed/presentation/screens/feed_screen.dart';
import 'package:bix/features/discover/presentation/screens/discover_screen.dart';
import 'package:bix/features/create/presentation/screens/create_screen.dart';
import 'package:bix/features/inbox/presentation/screens/inbox_screen.dart';
import 'package:bix/features/profile/presentation/screens/profile_screen.dart';

/// شاشة الصفحة الرئيسية
class HomeScreen extends StatefulWidget {
  /// مسار الشاشة
  static const String routeName = '/home';
  
  /// إنشاء شاشة الصفحة الرئيسية
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    const FeedScreen(),
    const DiscoverScreen(),
    const CreateScreen(),
    const InboxScreen(),
    const ProfileScreen(),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          // إذا كان الزر هو زر الإنشاء، نفتح شاشة الإنشاء بدلاً من تغيير المؤشر
          if (index == 2) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const CreateScreen(),
                fullscreenDialog: true,
              ),
            );
            return;
          }
          
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'استكشاف',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle, size: 40),
            label: 'إنشاء',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inbox),
            label: 'الرسائل',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'الملف الشخصي',
          ),
        ],
      ),
    );
  }
}