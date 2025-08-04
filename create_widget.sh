#!/bin/bash

# التحقق من وجود اسم الويدجت والميزة
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "الرجاء تحديد اسم الويدجت واسم الميزة"
  echo "مثال: ./create_widget.sh user_card profile"
  exit 1
fi

WIDGET_NAME=$1
FEATURE_NAME=$2
WIDGET_PATH="lib/features/$FEATURE_NAME/presentation/widgets"

# إنشاء المجلد إذا لم يكن موجوداً
mkdir -p "$WIDGET_PATH"

# إنشاء ملف الويدجت
echo "إنشاء ملف الويدجت: ${WIDGET_NAME}.dart"

# إنشاء محتوى ملف الويدجت
cat > "$WIDGET_PATH/${WIDGET_NAME}.dart" << EOL
import 'package:flutter/material.dart';
import 'package:bix/core/theme/app_theme.dart';

/// ويدجت ${WIDGET_NAME^}
class ${WIDGET_NAME^} extends StatelessWidget {
  /// إنشاء ويدجت ${WIDGET_NAME^}
  const ${WIDGET_NAME^}({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Text('ويدجت ${WIDGET_NAME^}'),
    );
  }
}
EOL

echo "تم إنشاء الويدجت بنجاح!"