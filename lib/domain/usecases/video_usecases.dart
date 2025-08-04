import 'dart:io';
import 'package:bix/data/models/video_model.dart';
import 'package:bix/data/models/comment_model.dart';
import 'package:bix/domain/repositories/video_repository.dart';

/// حالة استخدام الحصول على فيديوهات الصفحة الرئيسية (For You)
class GetForYouFeedUseCase {
  final VideoRepository _repository;
  
  GetForYouFeedUseCase(this._repository);
  
  /// تنفيذ الحصول على فيديوهات الصفحة الرئيسية
  Future<List<VideoModel>> execute({String? cursor, int limit = 10}) {
    return _repository.getForYouFeed(cursor: cursor, limit: limit);
  }
}

/// حالة استخدام الحصول على فيديوهات المتابَعين
class GetFollowingFeedUseCase {
  final VideoRepository _repository;
  
  GetFollowingFeedUseCase(this._repository);
  
  /// تنفيذ الحصول على فيديوهات المتابَعين
  Future<List<VideoModel>> execute({String? cursor, int limit = 10}) {
    return _repository.getFollowingFeed(cursor: cursor, limit: limit);
  }
}

/// حالة استخدام رفع فيديو جديد
class UploadVideoUseCase {
  final VideoRepository _repository;
  
  UploadVideoUseCase(this._repository);
  
  /// تنفيذ رفع فيديو جديد
  Future<VideoModel> execute({
    required File videoFile,
    required String description,
    List<String> hashtags = const [],
    String? soundId,
  }) {
    return _repository.uploadVideo(
      videoFile: videoFile,
      description: description,
      hashtags: hashtags,
      soundId: soundId,
    );
  }
}

/// حالة استخدام الإعجاب بفيديو
class LikeVideoUseCase {
  final VideoRepository _repository;
  
  LikeVideoUseCase(this._repository);
  
  /// تنفيذ الإعجاب بفيديو
  Future<bool> execute(String videoId) {
    return _repository.likeVideo(videoId);
  }
}

/// حالة استخدام إلغاء الإعجاب بفيديو
class UnlikeVideoUseCase {
  final VideoRepository _repository;
  
  UnlikeVideoUseCase(this._repository);
  
  /// تنفيذ إلغاء الإعجاب بفيديو
  Future<bool> execute(String videoId) {
    return _repository.unlikeVideo(videoId);
  }
}

/// حالة استخدام الحصول على تعليقات فيديو
class GetVideoCommentsUseCase {
  final VideoRepository _repository;
  
  GetVideoCommentsUseCase(this._repository);
  
  /// تنفيذ الحصول على تعليقات فيديو
  Future<List<CommentModel>> execute(String videoId, {String? cursor, int limit = 20}) {
    return _repository.getVideoComments(videoId, cursor: cursor, limit: limit);
  }
}

/// حالة استخدام إضافة تعليق على فيديو
class AddCommentUseCase {
  final VideoRepository _repository;
  
  AddCommentUseCase(this._repository);
  
  /// تنفيذ إضافة تعليق على فيديو
  Future<CommentModel> execute(String videoId, String content, {String? parentId}) {
    return _repository.addComment(videoId, content, parentId: parentId);
  }
}