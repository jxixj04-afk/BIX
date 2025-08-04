import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:bix/services/video_service.dart';
import 'package:bix/core/constants/app_constants.dart';

/// شاشة تحرير الفيديو
class EditVideoScreen extends StatefulWidget {
  /// ملف الفيديو
  final File videoFile;
  
  /// إنشاء شاشة تحرير الفيديو
  const EditVideoScreen({
    Key? key,
    required this.videoFile,
  }) : super(key: key);

  @override
  State<EditVideoScreen> createState() => _EditVideoScreenState();
}

class _EditVideoScreenState extends State<EditVideoScreen> {
  final VideoService _videoService = getIt<VideoService>();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _hashtagsController = TextEditingController();
  
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _isUploading = false;
  double _uploadProgress = 0.0;
  String? _errorMessage;
  
  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }
  
  @override
  void dispose() {
    _controller.dispose();
    _descriptionController.dispose();
    _hashtagsController.dispose();
    super.dispose();
  }
  
  Future<void> _initializePlayer() async {
    _controller = VideoPlayerController.file(widget.videoFile);
    
    try {
      await _controller.initialize();
      await _controller.setLooping(true);
      await _controller.play();
      
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'فشل تشغيل الفيديو: ${e.toString()}';
      });
      print('Error initializing video player: $e');
    }
  }
  
  Future<void> _uploadVideo() async {
    if (_isUploading) return;
    
    final description = _descriptionController.text.trim();
    final hashtagsText = _hashtagsController.text.trim();
    
    // تحويل نص الهاشتاغات إلى قائمة
    final List<String> hashtags = hashtagsText.isEmpty
        ? []
        : hashtagsText.split(' ')
            .where((tag) => tag.startsWith('#'))
            .map((tag) => tag.substring(1))
            .toList();
    
    setState(() {
      _isUploading = true;
      _uploadProgress = 0.0;
      _errorMessage = null;
    });
    
    try {
      // في التطبيق الحقيقي، يجب تنفيذ تحديث التقدم
      // هنا نحاكي تقدم الرفع
      for (int i = 1; i <= 10; i++) {
        await Future.delayed(const Duration(milliseconds: 300));
        setState(() {
          _uploadProgress = i / 10;
        });
      }
      
      final result = await _videoService.uploadVideo(
        widget.videoFile,
        description: description,
        hashtags: hashtags,
      );
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم رفع الفيديو بنجاح!'),
            backgroundColor: Colors.green,
          ),
        );
        
        Navigator.of(context).pop();
        Navigator.of(context).pop();
      }
    } catch (e) {
      setState(() {
        _isUploading = false;
        _errorMessage = 'فشل رفع الفيديو: ${e.toString()}';
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تحرير الفيديو'),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _isUploading ? null : _uploadVideo,
            child: const Text(
              'نشر',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: _errorMessage != null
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
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('العودة'),
                  ),
                ],
              ),
            )
          : _isUploading
              ? _buildUploadingUI()
              : _buildEditUI(),
    );
  }
  
  Widget _buildUploadingUI() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'جاري رفع الفيديو...',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 200,
            child: LinearProgressIndicator(
              value: _uploadProgress,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text('${(_uploadProgress * 100).toInt()}%'),
        ],
      ),
    );
  }
  
  Widget _buildEditUI() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // معاينة الفيديو
          AspectRatio(
            aspectRatio: _isInitialized
                ? _controller.value.aspectRatio
                : 9 / 16,
            child: _isInitialized
                ? VideoPlayer(_controller)
                : const Center(child: CircularProgressIndicator()),
          ),
          
          // أدوات التحرير
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // وصف الفيديو
                TextField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'وصف الفيديو',
                    hintText: 'أضف وصفاً لفيديو...',
                    border: OutlineInputBorder(),
                  ),
                  maxLength: AppConstants.commentMaxLength,
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                
                // الهاشتاغات
                TextField(
                  controller: _hashtagsController,
                  decoration: const InputDecoration(
                    labelText: 'الهاشتاغات',
                    hintText: '#ترند #مضحك #تحدي',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 24),
                
                // أدوات إضافية
                const Text(
                  'أدوات التحرير',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                // أزرار الأدوات
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildToolButton(
                      icon: Icons.music_note,
                      label: 'موسيقى',
                      onTap: () {
                        // فتح شاشة اختيار الموسيقى
                      },
                    ),
                    _buildToolButton(
                      icon: Icons.filter,
                      label: 'فلتر',
                      onTap: () {
                        // فتح شاشة اختيار الفلتر
                      },
                    ),
                    _buildToolButton(
                      icon: Icons.text_fields,
                      label: 'نص',
                      onTap: () {
                        // فتح شاشة إضافة نص
                      },
                    ),
                    _buildToolButton(
                      icon: Icons.cut,
                      label: 'قص',
                      onTap: () {
                        // فتح شاشة قص الفيديو
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildToolButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 30,
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }
}