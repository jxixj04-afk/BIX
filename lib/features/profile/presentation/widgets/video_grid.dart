import 'package:flutter/material.dart';
import 'package:bix/features/feed/presentation/screens/feed_screen.dart';

/// ويدجت شبكة الفيديوهات
class VideoGrid extends StatelessWidget {
  /// قائمة الفيديوهات
  final List<Map<String, dynamic>> videos;
  
  /// إنشاء ويدجت شبكة الفيديوهات
  const VideoGrid({
    Key? key,
    required this.videos,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (videos.isEmpty) {
      return const Center(
        child: Text('لا توجد فيديوهات'),
      );
    }
    
    return GridView.builder(
      padding: const EdgeInsets.all(2),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.6,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        return _buildVideoItem(context, video);
      },
    );
  }
  
  Widget _buildVideoItem(BuildContext context, Map<String, dynamic> video) {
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
          
          // عدد المشاهدات
          Positioned(
            bottom: 4,
            left: 4,
            child: Row(
              children: [
                const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 16,
                ),
                const SizedBox(width: 2),
                Text(
                  _formatCount(video['views_count'] ?? 0),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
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