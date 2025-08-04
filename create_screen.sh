#!/bin/bash

# التحقق من وجود اسم الشاشة والميزة
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "الرجاء تحديد اسم الميزة واسم الشاشة"
  echo "مثال: ./create_screen.sh settings settings_detail"
  exit 1
fi

FEATURE_NAME=$1
SCREEN_NAME=$2
SCREEN_PATH="lib/features/$FEATURE_NAME/presentation/screens"
WIDGETS_PATH="lib/features/$FEATURE_NAME/presentation/widgets"

# إنشاء المجلدات إذا لم تكن موجودة
mkdir -p "$SCREEN_PATH"
mkdir -p "$WIDGETS_PATH"

# إنشاء ملف الشاشة
echo "إنشاء ملف الشاشة: ${SCREEN_NAME}_screen.dart"

# إنشاء محتوى ملف الشاشة
cat > "$SCREEN_PATH/${SCREEN_NAME}_screen.dart" << EOL
import 'package:flutter/material.dart';
import 'package:bix/core/theme/app_theme.dart';

/// شاشة ${SCREEN_NAME^}
class ${SCREEN_NAME^}Screen extends StatefulWidget {
  /// اسم المسار للشاشة
  static const String routeName = '/${SCREEN_NAME}';

  /// إنشاء شاشة ${SCREEN_NAME^}
  const ${SCREEN_NAME^}Screen({Key? key}) : super(key: key);

  @override
  State<${SCREEN_NAME^}Screen> createState() => _${SCREEN_NAME^}ScreenState();
}

class _${SCREEN_NAME^}ScreenState extends State<${SCREEN_NAME^}Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('${SCREEN_NAME^}'),
      ),
      body: Center(
        child: const Text('محتوى شاشة ${SCREEN_NAME^}'),
      ),
    );
  }
}
EOL

# إنشاء ملف الويدجت
echo "إنشاء ملف الويدجت: ${SCREEN_NAME}_widget.dart"

# إنشاء محتوى ملف الويدجت
cat > "$WIDGETS_PATH/${SCREEN_NAME}_widget.dart" << EOL
import 'package:flutter/material.dart';

/// ويدجت ${SCREEN_NAME^}
class ${SCREEN_NAME^}Widget extends StatelessWidget {
  /// إنشاء ويدجت ${SCREEN_NAME^}
  const ${SCREEN_NAME^}Widget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: const Text('ويدجت ${SCREEN_NAME^}'),
    );
  }
}
EOL

echo "تم إنشاء الشاشة والويدجت بنجاح!"

# تحديث ملف app_routes.dart
ROUTES_PATH="lib/core/routes/app_routes.dart"

# التحقق من وجود الملف
if [ -f "$ROUTES_PATH" ]; then
  echo "تحديث ملف app_routes.dart"
  
  # إضافة استيراد الشاشة
  sed -i "/^import 'package:flutter\/material.dart';/a import 'package:bix/features/$FEATURE_NAME/presentation/screens/${SCREEN_NAME}_screen.dart';" "$ROUTES_PATH"
  
  # إضافة مسار الشاشة
  sed -i "/static Map<String, WidgetBuilder> routes = {/a \ \ \ \ ${SCREEN_NAME^}Screen.routeName: (context) => const ${SCREEN_NAME^}Screen()," "$ROUTES_PATH"
  
  echo "تم تحديث ملف app_routes.dart بنجاح"
else
  echo "تحذير: لم يتم العثور على ملف app_routes.dart"
fi