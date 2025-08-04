import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

/// شاشة الإشعارات
class NotificationsScreen extends StatefulWidget {
  /// مسار الشاشة
  static const String routeName = '/notifications';
  
  /// إنشاء شاشة الإشعارات
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _isLoading = false;
  String? _errorMessage;
  
  // بيانات تجريبية للإشعارات
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': '1',
      'type': 'like',
      'user': {
        'id': '123',
        'username': 'ahmed_ali',
        'avatar_url': null,
      },
      'content': 'أعجب بفيديو لك',
      'created_at': DateTime.now().subtract(const Duration(minutes: 5)),
      'is_read': false,
    },
    {
      'id': '2',
      'type': 'comment',
      'user': {
        'id': '456',
        'username': 'sara_ahmed',
        'avatar_url': null,
      },
      'content': 'علق على فيديو لك: "فيديو رائع!"',
      'created_at': DateTime.now().subtract(const Duration(hours: 2)),
      'is_read': false,
    },
    {
      'id': '3',
      'type': 'follow',
      'user': {
        'id': '789',
        'username': 'mohamed_hassan',
        'avatar_url': null,
      },
      'content': 'بدأ بمتابعتك',
      'created_at': DateTime.now().subtract(const Duration(days: 1)),
      'is_read': true,
    },
    {
      'id': '4',
      'type': 'mention',
      'user': {
        'id': '101',
        'username': 'layla_ibrahim',
        'avatar_url': null,
      },
      'content': 'ذكرك في تعليق: "@user شكراً على النصيحة"',
      'created_at': DateTime.now().subtract(const Duration(days: 2)),
      'is_read': true,
    },
  ];
  
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    
    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // إعادة تحميل الإشعارات
              },
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    }
    
    if (_notifications.isEmpty) {
      return const Center(
        child: Text('لا توجد إشعارات'),
      );
    }
    
    return ListView.builder(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return _buildNotificationItem(notification);
      },
    );
  }
  
  Widget _buildNotificationItem(Map<String, dynamic> notification) {
    final IconData icon;
    final Color iconColor;
    
    switch (notification['type']) {
      case 'like':
        icon = Icons.favorite;
        iconColor = Colors.red;
        break;
      case 'comment':
        icon = Icons.comment;
        iconColor = Colors.blue;
        break;
      case 'follow':
        icon = Icons.person_add;
        iconColor = Colors.green;
        break;
      case 'mention':
        icon = Icons.alternate_email;
        iconColor = Colors.purple;
        break;
      default:
        icon = Icons.notifications;
        iconColor = Colors.grey;
    }
    
    return ListTile(
      leading: Stack(
        children: [
          CircleAvatar(
            backgroundImage: notification['user']['avatar_url'] != null
                ? NetworkImage(notification['user']['avatar_url'])
                : null,
            child: notification['user']['avatar_url'] == null
                ? Text(notification['user']['username'][0].toUpperCase())
                : null,
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: iconColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 12,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      title: RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style,
          children: [
            TextSpan(
              text: '@${notification['user']['username']} ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: notification['content'],
            ),
          ],
        ),
      ),
      subtitle: Text(
        timeago.format(notification['created_at'], locale: 'ar'),
        style: TextStyle(
          color: Colors.grey[600],
          fontSize: 12,
        ),
      ),
      trailing: notification['is_read']
          ? null
          : Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                shape: BoxShape.circle,
              ),
            ),
      onTap: () {
        // تنفيذ الإجراء المناسب حسب نوع الإشعار
      },
      tileColor: notification['is_read'] ? null : Colors.grey[50],
    );
  }
}