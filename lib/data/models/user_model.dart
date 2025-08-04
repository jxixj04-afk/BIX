/// نموذج بيانات المستخدم
class UserModel {
  /// المعرف الفريد للمستخدم
  final String id;
  
  /// اسم المستخدم
  final String username;
  
  /// البريد الإلكتروني
  final String? email;
  
  /// نبذة عن المستخدم
  final String? bio;
  
  /// رابط الصورة الشخصية
  final String? avatarUrl;
  
  /// عدد المتابعين
  final int followersCount;
  
  /// عدد المتابَعين
  final int followingCount;
  
  /// عدد اللايكات المستلمة
  final int likesCount;
  
  /// عدد الفيديوهات المنشورة
  final int videosCount;
  
  /// هل المستخدم الحالي يتابع هذا المستخدم
  final bool isFollowing;
  
  /// تاريخ إنشاء الحساب
  final DateTime createdAt;
  
  /// تاريخ آخر تحديث للحساب
  final DateTime? updatedAt;
  
  /// إنشاء نموذج مستخدم جديد
  UserModel({
    required this.id,
    required this.username,
    this.email,
    this.bio,
    this.avatarUrl,
    this.followersCount = 0,
    this.followingCount = 0,
    this.likesCount = 0,
    this.videosCount = 0,
    this.isFollowing = false,
    required this.createdAt,
    this.updatedAt,
  });
  
  /// إنشاء نموذج من JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      bio: json['bio'],
      avatarUrl: json['avatar_url'],
      followersCount: json['followers_count'] ?? 0,
      followingCount: json['following_count'] ?? 0,
      likesCount: json['likes_count'] ?? 0,
      videosCount: json['videos_count'] ?? 0,
      isFollowing: json['is_following'] ?? false,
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
      'username': username,
      'email': email,
      'bio': bio,
      'avatar_url': avatarUrl,
      'followers_count': followersCount,
      'following_count': followingCount,
      'likes_count': likesCount,
      'videos_count': videosCount,
      'is_following': isFollowing,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
  
  /// إنشاء نسخة معدلة من النموذج
  UserModel copyWith({
    String? id,
    String? username,
    String? email,
    String? bio,
    String? avatarUrl,
    int? followersCount,
    int? followingCount,
    int? likesCount,
    int? videosCount,
    bool? isFollowing,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      likesCount: likesCount ?? this.likesCount,
      videosCount: videosCount ?? this.videosCount,
      isFollowing: isFollowing ?? this.isFollowing,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}