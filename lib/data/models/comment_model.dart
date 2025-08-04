import 'package:bix/data/models/user_model.dart';

/// نموذج بيانات التعليق
class CommentModel {
  /// المعرف الفريد للتعليق
  final String id;
  
  /// معلومات المستخدم صاحب التعليق
  final UserModel user;
  
  /// معرف الفيديو المعلق عليه
  final String videoId;
  
  /// محتوى التعليق
  final String content;
  
  /// معرف التعليق الأصلي (في حالة الرد على تعليق)
  final String? parentId;
  
  /// عدد اللايكات على التعليق
  final int likesCount;
  
  /// عدد الردود على التعليق
  final int repliesCount;
  
  /// هل المستخدم الحالي أعجب بالتعليق
  final bool isLiked;
  
  /// تاريخ إنشاء التعليق
  final DateTime createdAt;
  
  /// تاريخ آخر تحديث للتعليق
  final DateTime? updatedAt;
  
  /// إنشاء نموذج تعليق جديد
  CommentModel({
    required this.id,
    required this.user,
    required this.videoId,
    required this.content,
    this.parentId,
    this.likesCount = 0,
    this.repliesCount = 0,
    this.isLiked = false,
    required this.createdAt,
    this.updatedAt,
  });
  
  /// إنشاء نموذج من JSON
  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      user: UserModel.fromJson(json['user']),
      videoId: json['video_id'],
      content: json['content'],
      parentId: json['parent_id'],
      likesCount: json['likes_count'] ?? 0,
      repliesCount: json['replies_count'] ?? 0,
      isLiked: json['is_liked'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : null,
    );
  }
  
  /// تحويل النموذج إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'video_id': videoId,
      'content': content,
      'parent_id': parentId,
      'likes_count': likesCount,
      'replies_count': repliesCount,
      'is_liked': isLiked,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
  
  /// إنشاء نسخة معدلة من النموذج
  CommentModel copyWith({
    String? id,
    UserModel? user,
    String? videoId,
    String? content,
    String? parentId,
    int? likesCount,
    int? repliesCount,
    bool? isLiked,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CommentModel(
      id: id ?? this.id,
      user: user ?? this.user,
      videoId: videoId ?? this.videoId,
      content: content ?? this.content,
      parentId: parentId ?? this.parentId,
      likesCount: likesCount ?? this.likesCount,
      repliesCount: repliesCount ?? this.repliesCount,
      isLiked: isLiked ?? this.isLiked,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}