import 'dart:io';
import 'package:bix/domain/entities/user.dart';

/// واجهة مستودع المستخدم
abstract class UserRepository {
  /// الحصول على معلومات المستخدم بواسطة المعرف
  Future<User> getUserById(String id);
  
  /// الحصول على قائمة متابعي المستخدم
  Future<List<User>> getFollowers(String id, {String? cursor, int limit = 20});
  
  /// الحصول على قائمة المستخدمين الذين يتابعهم المستخدم
  Future<List<User>> getFollowing(String id, {String? cursor, int limit = 20});
  
  /// متابعة مستخدم
  Future<bool> followUser(String id);
  
  /// إلغاء متابعة مستخدم
  Future<bool> unfollowUser(String id);
  
  /// تحديث الملف الشخصي للمستخدم
  Future<User> updateProfile({String? bio, File? avatar});
  
  /// البحث عن مستخدمين
  Future<List<User>> searchUsers(String query, {String? cursor, int limit = 20});
  
  /// التحقق مما إذا كان المستخدم مسجل الدخول
  Future<bool> isLoggedIn();
  
  /// تسجيل الدخول باستخدام اسم المستخدم وكلمة المرور
  Future<User> login(String username, String password);
  
  /// تسجيل مستخدم جديد
  Future<User> register(String username, String email, String password);
  
  /// تسجيل الخروج
  Future<void> logout();
}