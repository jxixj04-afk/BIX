import 'package:flutter/material.dart';
import 'package:bix/features/auth/presentation/screens/login_screen.dart';
import 'package:bix/features/auth/presentation/screens/register_screen.dart';
import 'package:bix/features/auth/presentation/screens/splash_screen.dart';
import 'package:bix/features/home/presentation/screens/home_screen.dart';
import 'package:bix/features/feed/presentation/screens/feed_screen.dart';
import 'package:bix/features/discover/presentation/screens/discover_screen.dart';
import 'package:bix/features/create/presentation/screens/create_screen.dart';
import 'package:bix/features/inbox/presentation/screens/inbox_screen.dart';
import 'package:bix/features/profile/presentation/screens/profile_screen.dart';
import 'package:bix/features/comments/presentation/screens/comments_screen.dart';

/// مسارات التطبيق
class AppRoutes {
  /// مسارات التطبيق
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const SplashScreen(),
    LoginScreen.routeName: (context) => const LoginScreen(),
    RegisterScreen.routeName: (context) => const RegisterScreen(),
    HomeScreen.routeName: (context) => const HomeScreen(),
    FeedScreen.routeName: (context) => const FeedScreen(),
    DiscoverScreen.routeName: (context) => const DiscoverScreen(),
    CreateScreen.routeName: (context) => const CreateScreen(),
    InboxScreen.routeName: (context) => const InboxScreen(),
    ProfileScreen.routeName: (context) => const ProfileScreen(),
  };
  
  /// معالج المسارات غير المعروفة
  static Route<dynamic> onUnknownRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(
          title: const Text('خطأ'),
        ),
        body: const Center(
          child: Text('الصفحة غير موجودة'),
        ),
      ),
    );
  }
  
  /// معالج المسارات المسماة
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    
    switch (settings.name) {
      case ProfileScreen.routeName:
        if (args is String) {
          return MaterialPageRoute(
            builder: (context) => ProfileScreen(userId: args),
          );
        }
        return MaterialPageRoute(
          builder: (context) => const ProfileScreen(),
        );
        
      case CommentsScreen.routeName:
        if (args is String) {
          return MaterialPageRoute(
            builder: (context) => CommentsScreen(videoId: args),
          );
        }
        return null;
        
      default:
        return null;
    }
  }
}