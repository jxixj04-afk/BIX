import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:bix/services/video_service.dart';
import 'package:bix/core/constants/app_constants.dart';
import 'package:bix/features/create/presentation/screens/edit_video_screen.dart';

/// شاشة إنشاء فيديو جديد
class CreateScreen extends StatefulWidget {
  /// مسار الشاشة
  static const String routeName = '/create';
  
  /// إنشاء شاشة إنشاء فيديو جديد
  const CreateScreen({Key? key}) : super(key: key);

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final VideoService _videoService = getIt<VideoService>();
  final ImagePicker _picker = ImagePicker();
  
  bool _isLoading = false;
  
  Future<void> _recordVideo() async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.camera,
        maxDuration: Duration(seconds: AppConstants.videoMaxDuration),
      );
      
      if (video != null) {
        _navigateToEditScreen(File(video.path));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('فشل تسجيل الفيديو: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  Future<void> _pickVideoFromGallery() async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.gallery,
      );
      
      if (video != null) {
        _navigateToEditScreen(File(video.path));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('فشل اختيار الفيديو: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  void _navigateToEditScreen(File videoFile) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EditVideoScreen(videoFile: videoFile),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء فيديو'),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // أيقونة الكاميرا
                    const Icon(
                      Icons.video_camera_back,
                      size: 80,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 24),
                    
                    // عنوان
                    const Text(
                      'إنشاء فيديو جديد',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // وصف
                    Text(
                      'قم بتسجيل فيديو جديد أو اختر من المعرض',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    
                    // زر تسجيل فيديو
                    ElevatedButton.icon(
                      onPressed: _recordVideo,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('تسجيل فيديو'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        minimumSize: const Size.fromHeight(50),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // زر اختيار من المعرض
                    OutlinedButton.icon(
                      onPressed: _pickVideoFromGallery,
                      icon: const Icon(Icons.photo_library),
                      label: const Text('اختيار من المعرض'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        minimumSize: const Size.fromHeight(50),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}