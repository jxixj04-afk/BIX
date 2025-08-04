import 'package:flutter/material.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:bix/services/video_service.dart';
import 'package:bix/features/comments/presentation/widgets/comment_item.dart';

/// شاشة التعليقات
class CommentsScreen extends StatefulWidget {
  /// معرف الفيديو
  final String videoId;
  
  /// إنشاء شاشة التعليقات
  const CommentsScreen({
    Key? key,
    required this.videoId,
  }) : super(key: key);

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final VideoService _videoService = getIt<VideoService>();
  final TextEditingController _commentController = TextEditingController();
  
  List<Map<String, dynamic>> _comments = [];
  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _errorMessage;
  int _page = 1;
  
  @override
  void initState() {
    super.initState();
    _loadComments();
  }
  
  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }
  
  Future<void> _loadComments() async {
    if (_isLoading) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    
    try {
      final comments = await _videoService.getVideoComments(
        widget.videoId,
        page: _page,
      );
      
      setState(() {
        _comments.addAll(comments);
        _isLoading = false;
        _page++;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'فشل تحميل التعليقات: ${e.toString()}';
        _isLoading = false;
      });
    }
  }
  
  Future<void> _addComment() async {
    final comment = _commentController.text.trim();
    if (comment.isEmpty) return;
    
    setState(() {
      _isSubmitting = true;
    });
    
    try {
      final newComment = await _videoService.addComment(
        widget.videoId,
        comment,
      );
      
      setState(() {
        _comments.insert(0, newComment);
        _isSubmitting = false;
      });
      
      _commentController.clear();
    } catch (e) {
      setState(() {
        _isSubmitting = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('فشل إضافة التعليق: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('التعليقات'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // عدد التعليقات
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              '${_comments.length} تعليقات',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          
          // قائمة التعليقات
          Expanded(
            child: _comments.isEmpty && _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _comments.isEmpty && _errorMessage != null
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
                              onPressed: _loadComments,
                              child: const Text('إعادة المحاولة'),
                            ),
                          ],
                        ),
                      )
                    : _comments.isEmpty
                        ? const Center(
                            child: Text('لا توجد تعليقات بعد. كن أول من يعلق!'),
                          )
                        : NotificationListener<ScrollNotification>(
                            onNotification: (ScrollNotification scrollInfo) {
                              if (scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
                                _loadComments();
                              }
                              return true;
                            },
                            child: ListView.builder(
                              itemCount: _comments.length + (_isLoading ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index == _comments.length) {
                                  return const Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                }
                                
                                final comment = _comments[index];
                                return CommentItem(
                                  comment: comment,
                                );
                              },
                            ),
                          ),
          ),
          
          // حقل إضافة تعليق
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                // صورة المستخدم
                const CircleAvatar(
                  radius: 16,
                  child: Icon(Icons.person, size: 20),
                ),
                const SizedBox(width: 8),
                
                // حقل التعليق
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: const InputDecoration(
                      hintText: 'أضف تعليقاً...',
                      border: InputBorder.none,
                    ),
                    maxLines: 1,
                  ),
                ),
                
                // زر الإرسال
                IconButton(
                  onPressed: _isSubmitting ? null : _addComment,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}