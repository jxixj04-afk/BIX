import 'package:flutter/material.dart';
import 'package:bix/features/inbox/presentation/screens/notifications_screen.dart';
import 'package:bix/features/inbox/presentation/screens/messages_screen.dart';

/// شاشة صندوق الوارد
class InboxScreen extends StatefulWidget {
  /// مسار الشاشة
  static const String routeName = '/inbox';
  
  /// إنشاء شاشة صندوق الوارد
  const InboxScreen({Key? key}) : super(key: key);

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('صندوق الوارد'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'الإشعارات'),
            Tab(text: 'الرسائل'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          NotificationsScreen(),
          MessagesScreen(),
        ],
      ),
    );
  }
}