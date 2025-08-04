#!/bin/bash

# التحقق من وجود اسم الميزة
if [ -z "$1" ]; then
  echo "الرجاء تحديد اسم الميزة"
  echo "مثال: ./create_feature.sh settings"
  exit 1
fi

FEATURE_NAME=$1
FEATURE_PATH="lib/features/$FEATURE_NAME"

# إنشاء هيكل المجلدات
echo "إنشاء هيكل المجلدات للميزة: $FEATURE_NAME"

mkdir -p "$FEATURE_PATH/data/datasources"
mkdir -p "$FEATURE_PATH/data/models"
mkdir -p "$FEATURE_PATH/data/repositories"
mkdir -p "$FEATURE_PATH/domain/entities"
mkdir -p "$FEATURE_PATH/domain/repositories"
mkdir -p "$FEATURE_PATH/domain/usecases"
mkdir -p "$FEATURE_PATH/presentation/screens"
mkdir -p "$FEATURE_PATH/presentation/widgets"
mkdir -p "$FEATURE_PATH/presentation/providers"

# إنشاء ملفات أساسية
touch "$FEATURE_PATH/data/datasources/${FEATURE_NAME}_remote_datasource.dart"
touch "$FEATURE_PATH/data/datasources/${FEATURE_NAME}_local_datasource.dart"
touch "$FEATURE_PATH/data/models/${FEATURE_NAME}_model.dart"
touch "$FEATURE_PATH/data/repositories/${FEATURE_NAME}_repository_impl.dart"
touch "$FEATURE_PATH/domain/entities/${FEATURE_NAME}.dart"
touch "$FEATURE_PATH/domain/repositories/${FEATURE_NAME}_repository.dart"
touch "$FEATURE_PATH/domain/usecases/get_${FEATURE_NAME}.dart"
touch "$FEATURE_PATH/presentation/screens/${FEATURE_NAME}_screen.dart"
touch "$FEATURE_PATH/presentation/providers/${FEATURE_NAME}_provider.dart"

echo "تم إنشاء هيكل الميزة بنجاح في: $FEATURE_PATH"