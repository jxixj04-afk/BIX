import 'dart:io';
import 'package:bix/services/api_service.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:dio/dio.dart';

class VideoService {
  final ApiService _apiService = getIt<ApiService>();
  
  Future<List<Map<String, dynamic>>> getFeedVideos({int page = 1, int limit = 10}) async {
    try {
      final response = await _apiService.get('/videos/feed', queryParameters: {
        'page': page,
        'limit': limit,
      });
      
      return List<Map<String, dynamic>>.from(response.data['videos']);
    } catch (e) {
      throw Exception('Failed to fetch feed videos: $e');
    }
  }
  
  Future<List<Map<String, dynamic>>> getUserVideos(String userId, {int page = 1, int limit = 10}) async {
    try {
      final response = await _apiService.get('/users/$userId/videos', queryParameters: {
        'page': page,
        'limit': limit,
      });
      
      return List<Map<String, dynamic>>.from(response.data['videos']);
    } catch (e) {
      throw Exception('Failed to fetch user videos: $e');
    }
  }
  
  Future<Map<String, dynamic>> uploadVideo(File videoFile, {
    String? description,
    List<String>? hashtags,
    String? soundId,
  }) async {
    try {
      final formData = FormData.fromMap({
        'video': await MultipartFile.fromFile(videoFile.path),
        if (description != null) 'description': description,
        if (hashtags != null) 'hashtags': hashtags.join(','),
        if (soundId != null) 'sound_id': soundId,
      });
      
      final response = await _apiService.post(
        '/videos/upload',
        data: formData,
      );
      
      return response.data;
    } catch (e) {
      throw Exception('Failed to upload video: $e');
    }
  }
  
  Future<void> likeVideo(String videoId) async {
    try {
      await _apiService.post('/videos/$videoId/like');
    } catch (e) {
      throw Exception('Failed to like video: $e');
    }
  }
  
  Future<void> unlikeVideo(String videoId) async {
    try {
      await _apiService.delete('/videos/$videoId/like');
    } catch (e) {
      throw Exception('Failed to unlike video: $e');
    }
  }
  
  Future<List<Map<String, dynamic>>> getVideoComments(String videoId, {int page = 1, int limit = 20}) async {
    try {
      final response = await _apiService.get('/videos/$videoId/comments', queryParameters: {
        'page': page,
        'limit': limit,
      });
      
      return List<Map<String, dynamic>>.from(response.data['comments']);
    } catch (e) {
      throw Exception('Failed to fetch video comments: $e');
    }
  }
  
  Future<Map<String, dynamic>> addComment(String videoId, String content) async {
    try {
      final response = await _apiService.post('/videos/$videoId/comments', data: {
        'content': content,
      });
      
      return response.data;
    } catch (e) {
      throw Exception('Failed to add comment: $e');
    }
  }
}