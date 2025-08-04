/// كيان المستخدم الأساسي
class User {
  /// المعرف الفريد للمستخدم
  final String id;
  
  /// اسم المستخدم
  final String username;
  
  /// البريد الإلكتروني للمستخدم (اختياري)
  final String? email;
  
  /// نبذة عن المستخدم (اختياري)
  final String? bio;
  
  /// رابط الصورة الشخصية (اختياري)
  final String? avatarUrl;
  
  /// عدد المتابعين
  final int followersCount;
  
  /// عدد المتابَعين
  final int followingCount;
  
  /// عدد اللايكات المستلمة
  final int likesCount;
  
  /// عدد الفيديوهات المنشورة
  final int videosCount;
  
  /// ما إذا كان المستخدم الحالي يتابع هذا المستخدم
  final bool isFollowing;
  
  /// تاريخ إنشاء الحساب
  final DateTime createdAt;

  /// منشئ كيان المستخدم
  User({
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
  });
}