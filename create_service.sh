#!/bin/bash

# التحقق من وجود اسم الخدمة
if [ -z "$1" ]; then
  echo "الرجاء تحديد اسم الخدمة"
  echo "مثال: ./create_service.sh analytics"
  exit 1
fi

SERVICE_NAME=$1
SERVICE_PATH="lib/services"

# إنشاء ملف الخدمة
echo "إنشاء ملف الخدمة: ${SERVICE_NAME}_service.dart"

# إنشاء محتوى الملف
cat > "$SERVICE_PATH/${SERVICE_NAME}_service.dart" << EOL
import 'package:get_it/get_it.dart';

/// خدمة ${SERVICE_NAME^}
class ${SERVICE_NAME^}Service {
  /// مثيل خدمة ${SERVICE_NAME^}
  static ${SERVICE_NAME^}Service get instance => GetIt.instance<${SERVICE_NAME^}Service>();

  /// تهيئة الخدمة
  Future<void> init() async {
    // TODO: تهيئة الخدمة
  }
}
EOL

echo "تم إنشاء الخدمة بنجاح في: $SERVICE_PATH/${SERVICE_NAME}_service.dart"

# تحديث ملف dependency_injection.dart
DI_PATH="lib/core/di/dependency_injection.dart"

# التحقق من وجود الملف
if [ -f "$DI_PATH" ]; then
  echo "تحديث ملف dependency_injection.dart"
  
  # إضافة استيراد الخدمة
  sed -i "/^import 'package:bix\/services\//a import 'package:bix/services/${SERVICE_NAME}_service.dart';" "$DI_PATH"
  
  # إضافة تسجيل الخدمة
  sed -i "/\/\/ Services/a \ \ getIt.registerSingleton<${SERVICE_NAME^}Service>(${SERVICE_NAME^}Service());" "$DI_PATH"
  
  echo "تم تحديث ملف dependency_injection.dart بنجاح"
else
  echo "تحذير: لم يتم العثور على ملف dependency_injection.dart"
fi