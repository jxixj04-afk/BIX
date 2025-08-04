import 'package:flutter/material.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:bix/services/video_service.dart';
import 'package:bix/features/feed/presentation/widgets/video_player_item.dart';
import 'package:bix/features/feed/presentation/widgets/feed_actions.dart';
import 'package:bix/features/feed/presentation/widgets/feed_user_info.dart';

/// شاشة التغذية الرئيسية
class FeedScreen extends StatefulWidget {
  /// مسار الشاشة
  static const String routeName = '/feed';
  
  /// إنشاء شاشة التغذية
  const FeedScreen({Key? key}) : super(key: key);

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final VideoService _videoService = getIt<VideoService>();
  final PageController _pageController = PageController();
  
  List<Map<String, dynamic>> _videos = [];
  bool _isLoading = false;
  String? _errorMessage;
  int _currentPage = 0;
  
  @override
  void initState() {
    super.initState();
    _loadVideos();
  }
  
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  
  Future<void> _loadVideos() async {
    if (_isLoading) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    
    try {
      final videos = await _videoService.getFeedVideos(
        page: (_videos.length ~/ 10) + 1,
        limit: 10,
      );
      
      setState(() {
        _videos.addAll(videos);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'فشل تحميل الفيديوهات: ${e.toString()}';
        _isLoading = false;
      });
    }
  }
  
  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    
    // تحميل المزيد من الفيديوهات عند الاقتراب من نهاية القائمة
    if (page >= _videos.length - 3) {
      _loadVideos();
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _videos.isEmpty
          ? _buildLoadingOrError()
          : Stack(
              children: [
                // قائمة الفيديوهات
                PageView.builder(
                  controller: _pageController,
                  scrollDirection: Axis.vertical,
                  onPageChanged: _onPageChanged,
                  itemCount: _videos.length,
                  itemBuilder: (context, index) {
                    final video = _videos[index];
                    return _buildVideoItem(video);
                  },
                ),
                
                // شريط التبديل بين "للك" و"المتابَعين"
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildTabButton('للك', isSelected: true),
                        const SizedBox(width: 20),
                        _buildTabButton('المتابَعين', isSelected: false),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
  
  Widget _buildLoadingOrError() {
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
              onPressed: _loadVideos,
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    }
    
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
  
  Widget _buildTabButton(String title, {required bool isSelected}) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
      ),
    );
  }
  
  Widget _buildVideoItem(Map<String, dynamic> video) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // مشغل الفيديو
        VideoPlayerItem(
          videoUrl: video['video_url'],
        ),
        
        // معلومات المستخدم
        Positioned(
          left: 16,
          bottom: 100,
          child: FeedUserInfo(
            username: video['user']['username'],
            description: video['description'],
            soundName: video['sound'] != null ? video['sound']['name'] : 'الصوت الأصلي',
          ),
        ),
        
        // أزرار التفاعل
        Positioned(
          right: 16,
          bottom: 100,
          child: FeedActions(
            videoId: video['id'],
            likesCount: video['likes_count'],
            commentsCount: video['comments_count'],
            sharesCount: video['shares_count'],
            isLiked: video['is_liked'],
            avatarUrl: video['user']['avatar_url'],
          ),
        ),
      ],
    );
  }
}