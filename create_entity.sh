#!/bin/bash

# التحقق من وجود اسم الكيان
if [ -z "$1" ]; then
  echo "الرجاء تحديد اسم الكيان"
  echo "مثال: ./create_entity.sh user"
  exit 1
fi

ENTITY_NAME=$1
ENTITY_PATH="lib/domain/entities"

# إنشاء المجلد إذا لم يكن موجوداً
mkdir -p "$ENTITY_PATH"

# إنشاء ملف الكيان
echo "إنشاء ملف الكيان: ${ENTITY_NAME}.dart"

# إنشاء محتوى ملف الكيان
cat > "$ENTITY_PATH/${ENTITY_NAME}.dart" << EOL
import 'package:equatable/equatable.dart';

/// كيان ${ENTITY_NAME^}
class ${ENTITY_NAME^} extends Equatable {
  /// معرف ${ENTITY_NAME^}
  final String id;
  
  /// إنشاء كيان ${ENTITY_NAME^}
  const ${ENTITY_NAME^}({
    required this.id,
  });
  
  @override
  List<Object> get props => [id];
}
EOL

echo "تم إنشاء الكيان بنجاح!"