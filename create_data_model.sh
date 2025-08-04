#!/bin/bash

# التحقق من وجود اسم النموذج
if [ -z "$1" ]; then
  echo "الرجاء تحديد اسم النموذج"
  echo "مثال: ./create_data_model.sh user"
  exit 1
fi

MODEL_NAME=$1
MODEL_PATH="lib/data/models"

# إنشاء المجلد إذا لم يكن موجوداً
mkdir -p "$MODEL_PATH"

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
  
  /// إنشاء نسخة من النموذج مع تحديث بعض الحقول
  ${MODEL_NAME^}Model copyWith({
    String? id,
  }) {
    return ${MODEL_NAME^}Model(
      id: id ?? this.id,
    );
  }
}
EOL

echo "تم إنشاء نموذج البيانات بنجاح!"