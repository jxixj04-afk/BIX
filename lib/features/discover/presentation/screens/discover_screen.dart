import 'package:flutter/material.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:bix/services/video_service.dart';
import 'package:bix/features/feed/presentation/screens/feed_screen.dart';

/// شاشة الاستكشاف
class DiscoverScreen extends StatefulWidget {
  /// مسار الشاشة
  static const String routeName = '/discover';
  
  /// إنشاء شاشة الاستكشاف
  const DiscoverScreen({Key? key}) : super(key: key);

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final VideoService _videoService = getIt<VideoService>();
  final TextEditingController _searchController = TextEditingController();
  
  List<Map<String, dynamic>> _trendingVideos = [];
  List<Map<String, dynamic>> _searchResults = [];
  bool _isLoading = false;
  bool _isSearching = false;
  String? _errorMessage;
  
  @override
  void initState() {
    super.initState();
    _loadTrendingVideos();
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  
  Future<void> _loadTrendingVideos() async {
    if (_isLoading) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    
    try {
      // في التطبيق الحقيقي، يجب إضافة دالة للحصول على الفيديوهات الشائعة
      // هنا نستخدم دالة getFeedVideos كبديل مؤقت
      final videos = await _videoService.getFeedVideos(limit: 20);
      
      setState(() {
        _trendingVideos = videos;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'فشل تحميل الفيديوهات الشائعة: ${e.toString()}';
        _isLoading = false;
      });
    }
  }
  
  Future<void> _searchVideos(String query) async {
    if (query.isEmpty) {
      setState(() {
        _isSearching = false;
        _searchResults = [];
      });
      return;
    }
    
    setState(() {
      _isSearching = true;
      _isLoading = true;
      _errorMessage = null;
    });
    
    try {
      // في التطبيق الحقيقي، يجب إضافة دالة للبحث عن الفيديوهات
      // هنا نستخدم دالة getFeedVideos كبديل مؤقت
      final videos = await _videoService.getFeedVideos(limit: 10);
      
      setState(() {
        _searchResults = videos;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'فشل البحث: ${e.toString()}';
        _isLoading = false;
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'بحث...',
            border: InputBorder.none,
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      _searchVideos('');
                    },
                  )
                : null,
          ),
          onChanged: (value) {
            _searchVideos(value);
          },
        ),
      ),
      body: _isLoading && _trendingVideos.isEmpty && _searchResults.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage != null && _trendingVideos.isEmpty && _searchResults.isEmpty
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
                        onPressed: _isSearching
                            ? () => _searchVideos(_searchController.text)
                            : _loadTrendingVideos,
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                )
              : _isSearching
                  ? _buildSearchResults()
                  : _buildTrendingContent(),
    );
  }
  
  Widget _buildSearchResults() {
    if (_searchResults.isEmpty && !_isLoading) {
      return const Center(
        child: Text('لا توجد نتائج'),
      );
    }
    
    return GridView.builder(
      padding: const EdgeInsets.all(4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final video = _searchResults[index];
        return _buildVideoItem(video);
      },
    );
  }
  
  Widget _buildTrendingContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الهاشتاغات الشائعة
          _buildTrendingHashtags(),
          
          // الفيديوهات الشائعة
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'الفيديوهات الشائعة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          GridView.builder(
            padding: const EdgeInsets.all(4),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: _trendingVideos.length,
            itemBuilder: (context, index) {
              final video = _trendingVideos[index];
              return _buildVideoItem(video);
            },
          ),
        ],
      ),
    );
  }
  
  Widget _buildTrendingHashtags() {
    // قائمة الهاشتاغات الشائعة
    final trendingHashtags = [
      {'name': 'تحدي_الرقص', 'count': 1500000},
      {'name': 'مضحك', 'count': 1200000},
      {'name': 'تعليم', 'count': 900000},
      {'name': 'رياضة', 'count': 800000},
      {'name': 'طبخ', 'count': 750000},
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'الهاشتاغات الشائعة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 120,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            scrollDirection: Axis.horizontal,
            itemCount: trendingHashtags.length,
            itemBuilder: (context, index) {
              final hashtag = trendingHashtags[index];
              return _buildHashtagItem(hashtag);
            },
          ),
        ),
      ],
    );
  }
  
  Widget _buildHashtagItem(Map<String, dynamic> hashtag) {
    return GestureDetector(
      onTap: () {
        _searchController.text = '#${hashtag['name']}';
        _searchVideos(_searchController.text);
      },
      child: Container(
        width: 120,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.tag, size: 32),
            const SizedBox(height: 8),
            Text(
              '#${hashtag['name']}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              _formatCount(hashtag['count']),
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildVideoItem(Map<String, dynamic> video) {
    return GestureDetector(
      onTap: () {
        // فتح الفيديو في شاشة التغذية
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const FeedScreen(),
          ),
        );
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          // صورة الغلاف
          Image.network(
            video['cover_url'] ?? 'https://via.placeholder.com/150',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image),
              );
            },
          ),
          
          // معلومات الفيديو
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // اسم المستخدم
                  Text(
                    '@${video['user']['username']}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  // عدد المشاهدات
                  Row(
                    children: [
                      const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _formatCount(video['views_count'] ?? 0),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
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