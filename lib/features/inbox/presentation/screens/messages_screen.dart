import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:bix/features/inbox/presentation/screens/chat_screen.dart';

/// شاشة الرسائل
class MessagesScreen extends StatefulWidget {
  /// مسار الشاشة
  static const String routeName = '/messages';
  
  /// إنشاء شاشة الرسائل
  const MessagesScreen({Key? key}) : super(key: key);

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  bool _isLoading = false;
  String? _errorMessage;
  
  // بيانات تجريبية للمحادثات
  final List<Map<String, dynamic>> _conversations = [
    {
      'id': '1',
      'user': {
        'id': '123',
        'username': 'ahmed_ali',
        'avatar_url': null,
      },
      'last_message': {
        'content': 'مرحباً، كيف حالك؟',
        'is_read': false,
        'created_at': DateTime.now().subtract(const Duration(minutes: 5)),
        'is_mine': false,
      },
      'unread_count': 1,
    },
    {
      'id': '2',
      'user': {
        'id': '456',
        'username': 'sara_ahmed',
        'avatar_url': null,
      },
      'last_message': {
        'content': 'شكراً على الفيديو الرائع!',
        'is_read': true,
        'created_at': DateTime.now().subtract(const Duration(hours: 2)),
        'is_mine': true,
      },
      'unread_count': 0,
    },
    {
      'id': '3',
      'user': {
        'id': '789',
        'username': 'mohamed_hassan',
        'avatar_url': null,
      },
      'last_message': {
        'content': 'هل يمكنك مساعدتي في تحرير الفيديو؟',
        'is_read': true,
        'created_at': DateTime.now().subtract(const Duration(days: 1)),
        'is_mine': false,
      },
      'unread_count': 0,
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
                // إعادة تحميل المحادثات
              },
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    }
    
    if (_conversations.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.message,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            const Text(
              'لا توجد رسائل',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'ابدأ محادثة جديدة مع أصدقائك',
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // فتح شاشة البحث عن مستخدمين
              },
              child: const Text('بدء محادثة جديدة'),
            ),
          ],
        ),
      );
    }
    
    return ListView.builder(
      itemCount: _conversations.length,
      itemBuilder: (context, index) {
        final conversation = _conversations[index];
        return _buildConversationItem(conversation);
      },
    );
  }
  
  Widget _buildConversationItem(Map<String, dynamic> conversation) {
    final user = conversation['user'];
    final lastMessage = conversation['last_message'];
    final unreadCount = conversation['unread_count'];
    
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: user['avatar_url'] != null
            ? NetworkImage(user['avatar_url'])
            : null,
        child: user['avatar_url'] == null
            ? Text(user['username'][0].toUpperCase())
            : null,
      ),
      title: Text(
        '@${user['username']}',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Row(
        children: [
          if (lastMessage['is_mine'])
            const Text(
              'أنت: ',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          Expanded(
            child: Text(
              lastMessage['content'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: unreadCount > 0 && !lastMessage['is_mine']
                    ? Colors.black
                    : Colors.grey[600],
                fontWeight: unreadCount > 0 && !lastMessage['is_mine']
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            timeago.format(lastMessage['created_at'], locale: 'ar'),
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          if (unreadCount > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ChatScreen(
              conversationId: conversation['id'],
              user: user,
            ),
          ),
        );
      },
    );
  }
}