import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

/// شاشة المحادثة
class ChatScreen extends StatefulWidget {
  /// معرف المحادثة
  final String conversationId;
  
  /// بيانات المستخدم
  final Map<String, dynamic> user;
  
  /// إنشاء شاشة المحادثة
  const ChatScreen({
    Key? key,
    required this.conversationId,
    required this.user,
  }) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  bool _isLoading = false;
  bool _isSending = false;
  String? _errorMessage;
  
  // بيانات تجريبية للرسائل
  List<Map<String, dynamic>> _messages = [];
  
  @override
  void initState() {
    super.initState();
    _loadMessages();
  }
  
  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
  
  Future<void> _loadMessages() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    
    try {
      // في التطبيق الحقيقي، يجب استدعاء API لجلب الرسائل
      await Future.delayed(const Duration(milliseconds: 500));
      
      setState(() {
        _messages = [
          {
            'id': '1',
            'content': 'مرحباً، كيف حالك؟',
            'created_at': DateTime.now().subtract(const Duration(days: 1, hours: 2)),
            'is_mine': false,
          },
          {
            'id': '2',
            'content': 'أهلاً! أنا بخير، شكراً لسؤالك. وأنت؟',
            'created_at': DateTime.now().subtract(const Duration(days: 1, hours: 1, minutes: 45)),
            'is_mine': true,
          },
          {
            'id': '3',
            'content': 'أنا بخير أيضاً. أعجبني فيديو الطبخ الذي نشرته بالأمس!',
            'created_at': DateTime.now().subtract(const Duration(days: 1, hours: 1, minutes: 30)),
            'is_mine': false,
          },
          {
            'id': '4',
            'content': 'شكراً جزيلاً! سعيد أنه أعجبك. هل جربت الوصفة؟',
            'created_at': DateTime.now().subtract(const Duration(days: 1, hours: 1)),
            'is_mine': true,
          },
          {
            'id': '5',
            'content': 'نعم، وكانت لذيذة جداً! شكراً للمشاركة.',
            'created_at': DateTime.now().subtract(const Duration(minutes: 5)),
            'is_mine': false,
          },
        ];
        _isLoading = false;
      });
      
      // تمرير إلى آخر رسالة
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'فشل تحميل الرسائل: ${e.toString()}';
        _isLoading = false;
      });
    }
  }
  
  Future<void> _sendMessage() async {
    final message = _messageController.text.trim();
    if (message.isEmpty || _isSending) return;
    
    _messageController.clear();
    
    final newMessage = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'content': message,
      'created_at': DateTime.now(),
      'is_mine': true,
    };
    
    setState(() {
      _messages.add(newMessage);
      _isSending = true;
    });
    
    // تمرير إلى آخر رسالة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
    
    try {
      // في التطبيق الحقيقي، يجب استدعاء API لإرسال الرسالة
      await Future.delayed(const Duration(milliseconds: 500));
      
      setState(() {
        _isSending = false;
      });
    } catch (e) {
      // في حالة فشل الإرسال، نحذف الرسالة من القائمة
      setState(() {
        _messages.removeWhere((m) => m['id'] == newMessage['id']);
        _isSending = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('فشل إرسال الرسالة: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: widget.user['avatar_url'] != null
                  ? NetworkImage(widget.user['avatar_url'])
                  : null,
              child: widget.user['avatar_url'] == null
                  ? Text(widget.user['username'][0].toUpperCase())
                  : null,
            ),
            const SizedBox(width: 8),
            Text('@${widget.user['username']}'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam),
            onPressed: () {
              // بدء مكالمة فيديو
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // عرض قائمة خيارات إضافية
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // قائمة الرسائل
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _errorMessage != null
                    ? Center(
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
                              onPressed: _loadMessages,
                              child: const Text('إعادة المحاولة'),
                            ),
                          ],
                        ),
                      )
                    : _messages.isEmpty
                        ? const Center(
                            child: Text('لا توجد رسائل بعد. ابدأ المحادثة!'),
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            padding: const EdgeInsets.all(16),
                            itemCount: _messages.length,
                            itemBuilder: (context, index) {
                              final message = _messages[index];
                              return _buildMessageItem(message);
                            },
                          ),
          ),
          
          // حقل إرسال الرسالة
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                // زر إضافة مرفقات
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    // عرض قائمة المرفقات
                  },
                ),
                
                // حقل الرسالة
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: const InputDecoration(
                      hintText: 'اكتب رسالة...',
                      border: InputBorder.none,
                    ),
                    maxLines: null,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                
                // زر الإرسال
                IconButton(
                  icon: _isSending
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                  onPressed: _isSending ? null : _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildMessageItem(Map<String, dynamic> message) {
    final isMine = message['is_mine'];
    final createdAt = message['created_at'];
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // صورة المستخدم (للرسائل الواردة فقط)
          if (!isMine) ...[
            CircleAvatar(
              radius: 16,
              backgroundImage: widget.user['avatar_url'] != null
                  ? NetworkImage(widget.user['avatar_url'])
                  : null,
              child: widget.user['avatar_url'] == null
                  ? Text(widget.user['username'][0].toUpperCase())
                  : null,
            ),
            const SizedBox(width: 8),
          ],
          
          // فقاعة الرسالة
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.7,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isMine
                  ? Theme.of(context).primaryColor
                  : Colors.grey[200],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // نص الرسالة
                Text(
                  message['content'],
                  style: TextStyle(
                    color: isMine ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                
                // وقت الرسالة
                Text(
                  timeago.format(createdAt, locale: 'ar'),
                  style: TextStyle(
                    color: isMine ? Colors.white.withOpacity(0.7) : Colors.grey[600],
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          
          // المسافة بعد الرسالة (للرسائل الصادرة فقط)
          if (isMine)
            const SizedBox(width: 24),
        ],
      ),
    );
  }
}