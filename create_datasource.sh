#!/bin/bash

# التحقق من وجود اسم مصدر البيانات ونوعه
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "الرجاء تحديد اسم مصدر البيانات ونوعه (remote أو local)"
  echo "مثال: ./create_datasource.sh user remote"
  exit 1
fi

DATASOURCE_NAME=$1
DATASOURCE_TYPE=$2
DATASOURCE_PATH="lib/data/datasources"

# التحقق من نوع مصدر البيانات
if [ "$DATASOURCE_TYPE" != "remote" ] && [ "$DATASOURCE_TYPE" != "local" ]; then
  echo "نوع مصدر البيانات غير صالح. يجب أن يكون 'remote' أو 'local'"
  exit 1
fi

# إنشاء المجلد إذا لم يكن موجوداً
mkdir -p "$DATASOURCE_PATH"

# إنشاء ملف مصدر البيانات
echo "إنشاء ملف مصدر البيانات: ${DATASOURCE_NAME}_${DATASOURCE_TYPE}_data_source.dart"

if [ "$DATASOURCE_TYPE" == "remote" ]; then
  # إنشاء محتوى ملف مصدر البيانات عن بعد
  cat > "$DATASOURCE_PATH/${DATASOURCE_NAME}_${DATASOURCE_TYPE}_data_source.dart" << EOL
import 'package:bix/data/models/${DATASOURCE_NAME}_model.dart';
import 'package:bix/services/api_service.dart';
import 'package:bix/core/error/exceptions.dart';

/// واجهة مصدر البيانات عن بعد لـ ${DATASOURCE_NAME^}
abstract class ${DATASOURCE_NAME^}RemoteDataSource {
  /// الحصول على ${DATASOURCE_NAME^} بواسطة المعرف
  Future<${DATASOURCE_NAME^}Model> get${DATASOURCE_NAME^}(String id);
  
  /// الحصول على قائمة ${DATASOURCE_NAME^}
  Future<List<${DATASOURCE_NAME^}Model>> getAll${DATASOURCE_NAME^}s();
  
  /// إنشاء ${DATASOURCE_NAME^} جديد
  Future<${DATASOURCE_NAME^}Model> create${DATASOURCE_NAME^}(${DATASOURCE_NAME^}Model ${DATASOURCE_NAME}Model);
  
  /// تحديث ${DATASOURCE_NAME^}
  Future<${DATASOURCE_NAME^}Model> update${DATASOURCE_NAME^}(${DATASOURCE_NAME^}Model ${DATASOURCE_NAME}Model);
  
  /// حذف ${DATASOURCE_NAME^}
  Future<bool> delete${DATASOURCE_NAME^}(String id);
}

/// تنفيذ مصدر البيانات عن بعد لـ ${DATASOURCE_NAME^}
class ${DATASOURCE_NAME^}RemoteDataSourceImpl implements ${DATASOURCE_NAME^}RemoteDataSource {
  final ApiService _apiService;
  
  /// إنشاء مصدر البيانات عن بعد لـ ${DATASOURCE_NAME^}
  ${DATASOURCE_NAME^}RemoteDataSourceImpl(this._apiService);
  
  @override
  Future<${DATASOURCE_NAME^}Model> get${DATASOURCE_NAME^}(String id) async {
    try {
      final response = await _apiService.get('/${DATASOURCE_NAME}s/\$id');
      return ${DATASOURCE_NAME^}Model.fromJson(response.data);
    } catch (e) {
      throw ServerException();
    }
  }
  
  @override
  Future<List<${DATASOURCE_NAME^}Model>> getAll${DATASOURCE_NAME^}s() async {
    try {
      final response = await _apiService.get('/${DATASOURCE_NAME}s');
      return (response.data as List)
          .map((json) => ${DATASOURCE_NAME^}Model.fromJson(json))
          .toList();
    } catch (e) {
      throw ServerException();
    }
  }
  
  @override
  Future<${DATASOURCE_NAME^}Model> create${DATASOURCE_NAME^}(${DATASOURCE_NAME^}Model ${DATASOURCE_NAME}Model) async {
    try {
      final response = await _apiService.post(
        '/${DATASOURCE_NAME}s',
        data: ${DATASOURCE_NAME}Model.toJson(),
      );
      return ${DATASOURCE_NAME^}Model.fromJson(response.data);
    } catch (e) {
      throw ServerException();
    }
  }
  
  @override
  Future<${DATASOURCE_NAME^}Model> update${DATASOURCE_NAME^}(${DATASOURCE_NAME^}Model ${DATASOURCE_NAME}Model) async {
    try {
      final response = await _apiService.put(
        '/${DATASOURCE_NAME}s/\${${DATASOURCE_NAME}Model.id}',
        data: ${DATASOURCE_NAME}Model.toJson(),
      );
      return ${DATASOURCE_NAME^}Model.fromJson(response.data);
    } catch (e) {
      throw ServerException();
    }
  }
  
  @override
  Future<bool> delete${DATASOURCE_NAME^}(String id) async {
    try {
      await _apiService.delete('/${DATASOURCE_NAME}s/\$id');
      return true;
    } catch (e) {
      throw ServerException();
    }
  }
}
EOL
else
  # إنشاء محتوى ملف مصدر البيانات المحلي
  cat > "$DATASOURCE_PATH/${DATASOURCE_NAME}_${DATASOURCE_TYPE}_data_source.dart" << EOL
import 'dart:convert';
import 'package:bix/data/models/${DATASOURCE_NAME}_model.dart';
import 'package:bix/services/storage_service.dart';
import 'package:bix/core/error/exceptions.dart';

/// واجهة مصدر البيانات المحلي لـ ${DATASOURCE_NAME^}
abstract class ${DATASOURCE_NAME^}LocalDataSource {
  /// الحصول على ${DATASOURCE_NAME^} المخزن محلياً بواسطة المعرف
  Future<${DATASOURCE_NAME^}Model> get${DATASOURCE_NAME^}(String id);
  
  /// الحصول على قائمة ${DATASOURCE_NAME^} المخزنة محلياً
  Future<List<${DATASOURCE_NAME^}Model>> getAll${DATASOURCE_NAME^}s();
  
  /// تخزين ${DATASOURCE_NAME^} محلياً
  Future<void> cache${DATASOURCE_NAME^}(${DATASOURCE_NAME^}Model ${DATASOURCE_NAME}Model);
  
  /// تخزين قائمة ${DATASOURCE_NAME^} محلياً
  Future<void> cacheAll${DATASOURCE_NAME^}s(List<${DATASOURCE_NAME^}Model> ${DATASOURCE_NAME}Models);
  
  /// حذف ${DATASOURCE_NAME^} من التخزين المحلي
  Future<void> remove${DATASOURCE_NAME^}(String id);
  
  /// حذف جميع ${DATASOURCE_NAME^} من التخزين المحلي
  Future<void> clearAll${DATASOURCE_NAME^}s();
}

/// تنفيذ مصدر البيانات المحلي لـ ${DATASOURCE_NAME^}
class ${DATASOURCE_NAME^}LocalDataSourceImpl implements ${DATASOURCE_NAME^}LocalDataSource {
  final StorageService _storageService;
  
  /// مفتاح تخزين ${DATASOURCE_NAME^}
  static const String _${DATASOURCE_NAME}Key = '${DATASOURCE_NAME}_';
  
  /// مفتاح تخزين قائمة ${DATASOURCE_NAME^}
  static const String _${DATASOURCE_NAME}ListKey = '${DATASOURCE_NAME}_list';
  
  /// إنشاء مصدر البيانات المحلي لـ ${DATASOURCE_NAME^}
  ${DATASOURCE_NAME^}LocalDataSourceImpl(this._storageService);
  
  @override
  Future<${DATASOURCE_NAME^}Model> get${DATASOURCE_NAME^}(String id) async {
    try {
      final jsonString = await _storageService.getString('\$_${DATASOURCE_NAME}Key\$id');
      if (jsonString != null) {
        return ${DATASOURCE_NAME^}Model.fromJson(json.decode(jsonString));
      } else {
        throw CacheException();
      }
    } catch (e) {
      throw CacheException();
    }
  }
  
  @override
  Future<List<${DATASOURCE_NAME^}Model>> getAll${DATASOURCE_NAME^}s() async {
    try {
      final jsonString = await _storageService.getString(_${DATASOURCE_NAME}ListKey);
      if (jsonString != null) {
        final List<dynamic> jsonList = json.decode(jsonString);
        return jsonList
            .map((json) => ${DATASOURCE_NAME^}Model.fromJson(json))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      throw CacheException();
    }
  }
  
  @override
  Future<void> cache${DATASOURCE_NAME^}(${DATASOURCE_NAME^}Model ${DATASOURCE_NAME}Model) async {
    try {
      await _storageService.setString(
        '\$_${DATASOURCE_NAME}Key\${${DATASOURCE_NAME}Model.id}',
        json.encode(${DATASOURCE_NAME}Model.toJson()),
      );
    } catch (e) {
      throw CacheException();
    }
  }
  
  @override
  Future<void> cacheAll${DATASOURCE_NAME^}s(List<${DATASOURCE_NAME^}Model> ${DATASOURCE_NAME}Models) async {
    try {
      final jsonList = ${DATASOURCE_NAME}Models
          .map((model) => model.toJson())
          .toList();
      await _storageService.setString(
        _${DATASOURCE_NAME}ListKey,
        json.encode(jsonList),
      );
    } catch (e) {
      throw CacheException();
    }
  }
  
  @override
  Future<void> remove${DATASOURCE_NAME^}(String id) async {
    try {
      await _storageService.remove('\$_${DATASOURCE_NAME}Key\$id');
    } catch (e) {
      throw CacheException();
    }
  }
  
  @override
  Future<void> clearAll${DATASOURCE_NAME^}s() async {
    try {
      await _storageService.remove(_${DATASOURCE_NAME}ListKey);
    } catch (e) {
      throw CacheException();
    }
  }
}
EOL
fi

echo "تم إنشاء مصدر البيانات بنجاح!"