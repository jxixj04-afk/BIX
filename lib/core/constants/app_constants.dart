/// ثوابت التطبيق الأساسية
class AppConstants {
  /// اسم التطبيق
  static const String appName = 'Bix';
  
  /// عنوان API الأساسي
  static const String apiBaseUrl = 'https://api.bix.dev/api/v1';
  
  /// الحد الأقصى لمدة الفيديو بالثواني
  static const int videoMaxDuration = 60;
  
  /// الحد الأقصى لطول التعليق
  static const int commentMaxLength = 150;
  
  /// الحد الأقصى لطول النبذة الشخصية
  static const int bioMaxLength = 80;
  
  /// مفتاح تخزين رمز المصادقة
  static const String authTokenKey = 'auth_token';
  
  /// مفتاح تخزين معرف المستخدم
  static const String userIdKey = 'user_id';
  
  /// مفتاح تخزين إعدادات السمة
  static const String themeKey = 'app_theme';
  
  /// مفتاح تخزين اللغة
  static const String languageKey = 'app_language';
}