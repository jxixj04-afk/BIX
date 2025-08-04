import 'package:bix/data/models/user_model.dart';
import 'package:bix/data/models/sound_model.dart';

/// نموذج بيانات الفيديو
class VideoModel {
  /// المعرف الفريد للفيديو
  final String id;
  
  /// معلومات منشئ الفيديو
  final UserModel user;
  
  /// وصف الفيديو
  final String description;
  
  /// قائمة الهاشتاغات
  final List<String> hashtags;
  
  /// معلومات الصوت المستخدم (اختياري)
  final SoundModel? sound;
  
  /// مدة الفيديو بالثواني
  final double duration;
  
  /// عرض الفيديو بالبكسل
  final int width;
  
  /// ارتفاع الفيديو بالبكسل
  final int height;
  
  /// رابط الصورة المصغرة
  final String coverUrl;
  
  /// رابط ملف الفيديو
  final String videoUrl;
  
  /// عدد المشاهدات
  final int viewsCount;
  
  /// عدد اللايكات
  final int likesCount;
  
  /// عدد التعليقات
  final int commentsCount;
  
  /// عدد المشاركات
  final int sharesCount;
  
  /// هل المستخدم الحالي أعجب بالفيديو
  final bool isLiked;
  
  /// تاريخ نشر الفيديو
  final DateTime createdAt;
  
  /// تاريخ آخر تحديث للفيديو
  final DateTime? updatedAt;
  
  /// إنشاء نموذج فيديو جديد
  VideoModel({
    required this.id,
    required this.user,
    required this.description,
    required this.hashtags,
    this.sound,
    required this.duration,
    required this.width,
    required this.height,
    required this.coverUrl,
    required this.videoUrl,
    this.viewsCount = 0,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.isLiked = false,
    required this.createdAt,
    this.updatedAt,
  });
  
  /// إنشاء نموذج من JSON
  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      user: UserModel.fromJson(json['user']),
      description: json['description'],
      hashtags: List<String>.from(json['hashtags'] ?? []),
      sound: json['sound'] != null ? SoundModel.fromJson(json['sound']) : null,
      duration: json['duration']?.toDouble() ?? 0.0,
      width: json['width'] ?? 1080,
      height: json['height'] ?? 1920,
      coverUrl: json['cover_url'],
      videoUrl: json['video_url'],
      viewsCount: json['views_count'] ?? 0,
      likesCount: json['likes_count'] ?? 0,
      commentsCount: json['comments_count'] ?? 0,
      sharesCount: json['shares_count'] ?? 0,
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
      'description': description,
      'hashtags': hashtags,
      'sound': sound?.toJson(),
      'duration': duration,
      'width': width,
      'height': height,
      'cover_url': coverUrl,
      'video_url': videoUrl,
      'views_count': viewsCount,
      'likes_count': likesCount,
      'comments_count': commentsCount,
      'shares_count': sharesCount,
      'is_liked': isLiked,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
  
  /// إنشاء نسخة معدلة من النموذج
  VideoModel copyWith({
    String? id,
    UserModel? user,
    String? description,
    List<String>? hashtags,
    SoundModel? sound,
    double? duration,
    int? width,
    int? height,
    String? coverUrl,
    String? videoUrl,
    int? viewsCount,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
    bool? isLiked,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VideoModel(
      id: id ?? this.id,
      user: user ?? this.user,
      description: description ?? this.description,
      hashtags: hashtags ?? this.hashtags,
      sound: sound ?? this.sound,
      duration: duration ?? this.duration,
      width: width ?? this.width,
      height: height ?? this.height,
      coverUrl: coverUrl ?? this.coverUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      viewsCount: viewsCount ?? this.viewsCount,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
      isLiked: isLiked ?? this.isLiked,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}