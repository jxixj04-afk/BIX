#!/bin/bash

# التحقق من وجود اسم النموذج
if [ -z "$1" ]; then
  echo "الرجاء تحديد اسم النموذج"
  echo "مثال: ./create_model.sh user"
  exit 1
fi

MODEL_NAME=$1
MODEL_PATH="lib/data/models"
ENTITY_PATH="lib/domain/entities"

# إنشاء المجلدات إذا لم تكن موجودة
mkdir -p "$MODEL_PATH"
mkdir -p "$ENTITY_PATH"

# إنشاء ملف الكيان
echo "إنشاء ملف الكيان: ${MODEL_NAME}.dart"

# إنشاء محتوى ملف الكيان
cat > "$ENTITY_PATH/${MODEL_NAME}.dart" << EOL
/// كيان ${MODEL_NAME^}
class ${MODEL_NAME^} {
  /// معرف ${MODEL_NAME^}
  final String id;
  
  /// إنشاء كيان ${MODEL_NAME^}
  const ${MODEL_NAME^}({
    required this.id,
  });
}
EOL

# إنشاء ملف النموذج
echo "إنشاء ملف النموذج: ${MODEL_NAME}_model.dart"

# إنشاء محتوى ملف النموذج
cat > "$MODEL_PATH/${MODEL_NAME}_model.dart" << EOL
import 'package:bix/domain/entities/${MODEL_NAME}.dart';

/// نموذج ${MODEL_NAME^}
class ${MODEL_NAME^}Model extends ${MODEL_NAME^} {
  /// إنشاء نموذج ${MODEL_NAME^}
  const ${MODEL_NAME^}Model({
    required String id,
  }) : super(id: id);
  
  /// إنشاء نموذج من JSON
  factory ${MODEL_NAME^}Model.fromJson(Map<String, dynamic> json) {
    return ${MODEL_NAME^}Model(
      id: json['id'] as String,
    );
  }
  
  /// تحويل النموذج إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
    };
  }
}
EOL

echo "تم إنشاء النموذج والكيان بنجاح!"