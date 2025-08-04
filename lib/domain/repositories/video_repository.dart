import 'dart:io';
import 'package:bix/data/models/video_model.dart';
import 'package:bix/data/models/comment_model.dart';

/// واجهة مستودع الفيديو
abstract class VideoRepository {
  /// الحصول على فيديو بواسطة المعرف
  Future<VideoModel> getVideoById(String id);
  
  /// الحصول على قائمة الفيديوهات الموصى بها
  Future<List<VideoModel>> getForYouFeed({String? cursor, int limit = 10});
  
  /// الحصول على قائمة فيديوهات المستخدمين المتابَعين
  Future<List<VideoModel>> getFollowingFeed({String? cursor, int limit = 10});
  
  /// الحصول على قائمة فيديوهات مستخدم معين
  Future<List<VideoModel>> getUserVideos(String userId, {String? cursor, int limit = 20});
  
  /// الحصول على قائمة الفيديوهات المعجب بها من قبل مستخدم معين
  Future<List<VideoModel>> getLikedVideos(String userId, {String? cursor, int limit = 20});
  
  /// رفع فيديو جديد
  Future<VideoModel> uploadVideo({
    required File videoFile,
    required String description,
    List<String> hashtags = const [],
    String? soundId,
  });
  
  /// الإعجاب بفيديو
  Future<bool> likeVideo(String id);
  
  /// إلغاء الإعجاب بفيديو
  Future<bool> unlikeVideo(String id);
  
  /// مشاركة فيديو
  Future<bool> shareVideo(String id);
  
  /// الحصول على تعليقات فيديو
  Future<List<CommentModel>> getVideoComments(String videoId, {String? cursor, int limit = 20});
  
  /// إضافة تعليق على فيديو
  Future<CommentModel> addComment(String videoId, String content, {String? parentId});
  
  /// الإعجاب بتعليق
  Future<bool> likeComment(String id);
  
  /// إلغاء الإعجاب بتعليق
  Future<bool> unlikeComment(String id);
  
  /// البحث عن فيديوهات
  Future<List<VideoModel>> searchVideos(String query, {String? cursor, int limit = 20});
  
  /// الحصول على الفيديوهات الشائعة
  Future<List<VideoModel>> getTrendingVideos({String? cursor, int limit = 20});
}