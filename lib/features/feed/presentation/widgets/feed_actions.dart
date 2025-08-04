import 'package:flutter/material.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:bix/services/video_service.dart';
import 'package:bix/features/comments/presentation/screens/comments_screen.dart';

/// ويدجت أزرار التفاعل مع الفيديو
class FeedActions extends StatefulWidget {
  /// معرف الفيديو
  final String videoId;
  
  /// عدد الإعجابات
  final int likesCount;
  
  /// عدد التعليقات
  final int commentsCount;
  
  /// عدد المشاركات
  final int sharesCount;
  
  /// هل المستخدم الحالي أعجب بالفيديو
  final bool isLiked;
  
  /// رابط الصورة الشخصية للمستخدم
  final String? avatarUrl;
  
  /// إنشاء ويدجت أزرار التفاعل
  const FeedActions({
    Key? key,
    required this.videoId,
    required this.likesCount,
    required this.commentsCount,
    required this.sharesCount,
    required this.isLiked,
    this.avatarUrl,
  }) : super(key: key);

  @override
  State<FeedActions> createState() => _FeedActionsState();
}

class _FeedActionsState extends State<FeedActions> {
  final VideoService _videoService = getIt<VideoService>();
  
  late bool _isLiked;
  late int _likesCount;
  late int _commentsCount;
  late int _sharesCount;
  
  @override
  void initState() {
    super.initState();
    _isLiked = widget.isLiked;
    _likesCount = widget.likesCount;
    _commentsCount = widget.commentsCount;
    _sharesCount = widget.sharesCount;
  }
  
  Future<void> _toggleLike() async {
    setState(() {
      if (_isLiked) {
        _isLiked = false;
        _likesCount--;
      } else {
        _isLiked = true;
        _likesCount++;
      }
    });
    
    try {
      if (_isLiked) {
        await _videoService.likeVideo(widget.videoId);
      } else {
        await _videoService.unlikeVideo(widget.videoId);
      }
    } catch (e) {
      // في حالة فشل العملية، نعيد الحالة إلى ما كانت عليه
      setState(() {
        if (_isLiked) {
          _isLiked = false;
          _likesCount--;
        } else {
          _isLiked = true;
          _likesCount++;
        }
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('فشلت العملية: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  void _showComments() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CommentsScreen(
          videoId: widget.videoId,
        ),
      ),
    );
  }
  
  void _shareVideo() {
    // تنفيذ مشاركة الفيديو
    // يمكن استخدام مكتبة share_plus لمشاركة الفيديو
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تمت مشاركة الفيديو'),
      ),
    );
    
    setState(() {
      _sharesCount++;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // صورة المستخدم
        _buildProfileAvatar(),
        const SizedBox(height: 20),
        
        // زر الإعجاب
        _buildActionButton(
          icon: _isLiked ? Icons.favorite : Icons.favorite_border,
          count: _likesCount,
          color: _isLiked ? Colors.red : Colors.white,
          onTap: _toggleLike,
        ),
        const SizedBox(height: 20),
        
        // زر التعليقات
        _buildActionButton(
          icon: Icons.comment,
          count: _commentsCount,
          onTap: _showComments,
        ),
        const SizedBox(height: 20),
        
        // زر المشاركة
        _buildActionButton(
          icon: Icons.share,
          count: _sharesCount,
          onTap: _shareVideo,
        ),
        const SizedBox(height: 20),
        
        // زر الصوت
        _buildMusicDisc(),
      ],
    );
  }
  
  Widget _buildProfileAvatar() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: ClipOval(
            child: widget.avatarUrl != null
                ? Image.network(
                    widget.avatarUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.person, color: Colors.white);
                    },
                  )
                : const Icon(Icons.person, color: Colors.white),
          ),
        ),
        Positioned(
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Colors.pink,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add,
              size: 16,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildActionButton({
    required IconData icon,
    required int count,
    Color color = Colors.white,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Icon(
            icon,
            color: color,
            size: 32,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _formatCount(count),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
  
  Widget _buildMusicDisc() {
    return Container(
      width: 50,
      height: 50,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black.withOpacity(0.3),
      ),
      child: const Icon(
        Icons.music_note,
        color: Colors.white,
      ),
    );
  }
  
  String _formatCount(int count) {
    if (count < 1000) {
      return count.toString();
    } else if (count < 1000000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    } else {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    }
  }
}