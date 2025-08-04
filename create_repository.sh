#!/bin/bash

# التحقق من وجود اسم المستودع
if [ -z "$1" ]; then
  echo "الرجاء تحديد اسم المستودع"
  echo "مثال: ./create_repository.sh user"
  exit 1
fi

REPO_NAME=$1
DOMAIN_REPO_PATH="lib/domain/repositories"
DATA_REPO_PATH="lib/data/repositories"
DATA_SOURCE_PATH="lib/data/datasources"

# إنشاء المجلدات إذا لم تكن موجودة
mkdir -p "$DOMAIN_REPO_PATH"
mkdir -p "$DATA_REPO_PATH"
mkdir -p "$DATA_SOURCE_PATH"

# إنشاء ملف واجهة المستودع
echo "إنشاء ملف واجهة المستودع: ${REPO_NAME}_repository.dart"

# إنشاء محتوى ملف واجهة المستودع
cat > "$DOMAIN_REPO_PATH/${REPO_NAME}_repository.dart" << EOL
import 'package:dartz/dartz.dart';
import 'package:bix/core/error/failures.dart';
import 'package:bix/domain/entities/${REPO_NAME}.dart';

/// واجهة مستودع ${REPO_NAME^}
abstract class ${REPO_NAME^}Repository {
  /// الحصول على ${REPO_NAME^} بواسطة المعرف
  Future<Either<Failure, ${REPO_NAME^}>> get${REPO_NAME^}(String id);
  
  /// الحصول على قائمة ${REPO_NAME^}
  Future<Either<Failure, List<${REPO_NAME^}>>> getAll${REPO_NAME^}s();
  
  /// إنشاء ${REPO_NAME^} جديد
  Future<Either<Failure, ${REPO_NAME^}>> create${REPO_NAME^}(${REPO_NAME^} ${REPO_NAME});
  
  /// تحديث ${REPO_NAME^}
  Future<Either<Failure, ${REPO_NAME^}>> update${REPO_NAME^}(${REPO_NAME^} ${REPO_NAME});
  
  /// حذف ${REPO_NAME^}
  Future<Either<Failure, bool>> delete${REPO_NAME^}(String id);
}
EOL

# إنشاء ملف مصدر البيانات عن بعد
echo "إنشاء ملف مصدر البيانات عن بعد: ${REPO_NAME}_remote_data_source.dart"

# إنشاء محتوى ملف مصدر البيانات عن بعد
cat > "$DATA_SOURCE_PATH/${REPO_NAME}_remote_data_source.dart" << EOL
import 'package:bix/data/models/${REPO_NAME}_model.dart';
import 'package:bix/services/api_service.dart';

/// واجهة مصدر البيانات عن بعد لـ ${REPO_NAME^}
abstract class ${REPO_NAME^}RemoteDataSource {
  /// الحصول على ${REPO_NAME^} بواسطة المعرف
  Future<${REPO_NAME^}Model> get${REPO_NAME^}(String id);
  
  /// الحصول على قائمة ${REPO_NAME^}
  Future<List<${REPO_NAME^}Model>> getAll${REPO_NAME^}s();
  
  /// إنشاء ${REPO_NAME^} جديد
  Future<${REPO_NAME^}Model> create${REPO_NAME^}(${REPO_NAME^}Model ${REPO_NAME}Model);
  
  /// تحديث ${REPO_NAME^}
  Future<${REPO_NAME^}Model> update${REPO_NAME^}(${REPO_NAME^}Model ${REPO_NAME}Model);
  
  /// حذف ${REPO_NAME^}
  Future<bool> delete${REPO_NAME^}(String id);
}

/// تنفيذ مصدر البيانات عن بعد لـ ${REPO_NAME^}
class ${REPO_NAME^}RemoteDataSourceImpl implements ${REPO_NAME^}RemoteDataSource {
  final ApiService _apiService;
  
  /// إنشاء مصدر البيانات عن بعد لـ ${REPO_NAME^}
  ${REPO_NAME^}RemoteDataSourceImpl(this._apiService);
  
  @override
  Future<${REPO_NAME^}Model> get${REPO_NAME^}(String id) async {
    final response = await _apiService.get('/${REPO_NAME}s/\$id');
    return ${REPO_NAME^}Model.fromJson(response.data);
  }
  
  @override
  Future<List<${REPO_NAME^}Model>> getAll${REPO_NAME^}s() async {
    final response = await _apiService.get('/${REPO_NAME}s');
    return (response.data as List)
        .map((json) => ${REPO_NAME^}Model.fromJson(json))
        .toList();
  }
  
  @override
  Future<${REPO_NAME^}Model> create${REPO_NAME^}(${REPO_NAME^}Model ${REPO_NAME}Model) async {
    final response = await _apiService.post(
      '/${REPO_NAME}s',
      data: ${REPO_NAME}Model.toJson(),
    );
    return ${REPO_NAME^}Model.fromJson(response.data);
  }
  
  @override
  Future<${REPO_NAME^}Model> update${REPO_NAME^}(${REPO_NAME^}Model ${REPO_NAME}Model) async {
    final response = await _apiService.put(
      '/${REPO_NAME}s/\${${REPO_NAME}Model.id}',
      data: ${REPO_NAME}Model.toJson(),
    );
    return ${REPO_NAME^}Model.fromJson(response.data);
  }
  
  @override
  Future<bool> delete${REPO_NAME^}(String id) async {
    await _apiService.delete('/${REPO_NAME}s/\$id');
    return true;
  }
}
EOL

# إنشاء ملف مصدر البيانات المحلي
echo "إنشاء ملف مصدر البيانات المحلي: ${REPO_NAME}_local_data_source.dart"

# إنشاء محتوى ملف مصدر البيانات المحلي
cat > "$DATA_SOURCE_PATH/${REPO_NAME}_local_data_source.dart" << EOL
import 'dart:convert';
import 'package:bix/data/models/${REPO_NAME}_model.dart';
import 'package:bix/services/storage_service.dart';

/// واجهة مصدر البيانات المحلي لـ ${REPO_NAME^}
abstract class ${REPO_NAME^}LocalDataSource {
  /// الحصول على ${REPO_NAME^} المخزن محلياً بواسطة المعرف
  Future<${REPO_NAME^}Model> get${REPO_NAME^}(String id);
  
  /// الحصول على قائمة ${REPO_NAME^} المخزنة محلياً
  Future<List<${REPO_NAME^}Model>> getAll${REPO_NAME^}s();
  
  /// تخزين ${REPO_NAME^} محلياً
  Future<void> cache${REPO_NAME^}(${REPO_NAME^}Model ${REPO_NAME}Model);
  
  /// تخزين قائمة ${REPO_NAME^} محلياً
  Future<void> cacheAll${REPO_NAME^}s(List<${REPO_NAME^}Model> ${REPO_NAME}Models);
  
  /// حذف ${REPO_NAME^} من التخزين المحلي
  Future<void> remove${REPO_NAME^}(String id);
  
  /// حذف جميع ${REPO_NAME^} من التخزين المحلي
  Future<void> clearAll${REPO_NAME^}s();
}

/// تنفيذ مصدر البيانات المحلي لـ ${REPO_NAME^}
class ${REPO_NAME^}LocalDataSourceImpl implements ${REPO_NAME^}LocalDataSource {
  final StorageService _storageService;
  
  /// مفتاح تخزين ${REPO_NAME^}
  static const String _${REPO_NAME}Key = '${REPO_NAME}_';
  
  /// مفتاح تخزين قائمة ${REPO_NAME^}
  static const String _${REPO_NAME}ListKey = '${REPO_NAME}_list';
  
  /// إنشاء مصدر البيانات المحلي لـ ${REPO_NAME^}
  ${REPO_NAME^}LocalDataSourceImpl(this._storageService);
  
  @override
  Future<${REPO_NAME^}Model> get${REPO_NAME^}(String id) async {
    final jsonString = await _storageService.getString('\$_${REPO_NAME}Key\$id');
    if (jsonString != null) {
      return ${REPO_NAME^}Model.fromJson(json.decode(jsonString));
    } else {
      throw Exception('${REPO_NAME^} not found in cache');
    }
  }
  
  @override
  Future<List<${REPO_NAME^}Model>> getAll${REPO_NAME^}s() async {
    final jsonString = await _storageService.getString(_${REPO_NAME}ListKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList
          .map((json) => ${REPO_NAME^}Model.fromJson(json))
          .toList();
    } else {
      return [];
    }
  }
  
  @override
  Future<void> cache${REPO_NAME^}(${REPO_NAME^}Model ${REPO_NAME}Model) async {
    await _storageService.setString(
      '\$_${REPO_NAME}Key\${${REPO_NAME}Model.id}',
      json.encode(${REPO_NAME}Model.toJson()),
    );
  }
  
  @override
  Future<void> cacheAll${REPO_NAME^}s(List<${REPO_NAME^}Model> ${REPO_NAME}Models) async {
    final jsonList = ${REPO_NAME}Models
        .map((model) => model.toJson())
        .toList();
    await _storageService.setString(
      _${REPO_NAME}ListKey,
      json.encode(jsonList),
    );
  }
  
  @override
  Future<void> remove${REPO_NAME^}(String id) async {
    await _storageService.remove('\$_${REPO_NAME}Key\$id');
  }
  
  @override
  Future<void> clearAll${REPO_NAME^}s() async {
    await _storageService.remove(_${REPO_NAME}ListKey);
  }
}
EOL

# إنشاء ملف تنفيذ المستودع
echo "إنشاء ملف تنفيذ المستودع: ${REPO_NAME}_repository_impl.dart"

# إنشاء محتوى ملف تنفيذ المستودع
cat > "$DATA_REPO_PATH/${REPO_NAME}_repository_impl.dart" << EOL
import 'package:dartz/dartz.dart';
import 'package:bix/core/error/failures.dart';
import 'package:bix/core/error/exceptions.dart';
import 'package:bix/core/network/network_info.dart';
import 'package:bix/data/datasources/${REPO_NAME}_remote_data_source.dart';
import 'package:bix/data/datasources/${REPO_NAME}_local_data_source.dart';
import 'package:bix/data/models/${REPO_NAME}_model.dart';
import 'package:bix/domain/entities/${REPO_NAME}.dart';
import 'package:bix/domain/repositories/${REPO_NAME}_repository.dart';

/// تنفيذ مستودع ${REPO_NAME^}
class ${REPO_NAME^}RepositoryImpl implements ${REPO_NAME^}Repository {
  final ${REPO_NAME^}RemoteDataSource _remoteDataSource;
  final ${REPO_NAME^}LocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;
  
  /// إنشاء مستودع ${REPO_NAME^}
  ${REPO_NAME^}RepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
  );
  
  @override
  Future<Either<Failure, ${REPO_NAME^}>> get${REPO_NAME^}(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final remote${REPO_NAME^} = await _remoteDataSource.get${REPO_NAME^}(id);
        await _localDataSource.cache${REPO_NAME^}(remote${REPO_NAME^});
        return Right(remote${REPO_NAME^});
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      try {
        final local${REPO_NAME^} = await _localDataSource.get${REPO_NAME^}(id);
        return Right(local${REPO_NAME^});
      } on CacheException {
        return Left(CacheFailure());
      }
    }
  }
  
  @override
  Future<Either<Failure, List<${REPO_NAME^}>>> getAll${REPO_NAME^}s() async {
    if (await _networkInfo.isConnected) {
      try {
        final remote${REPO_NAME^}s = await _remoteDataSource.getAll${REPO_NAME^}s();
        await _localDataSource.cacheAll${REPO_NAME^}s(remote${REPO_NAME^}s);
        return Right(remote${REPO_NAME^}s);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      try {
        final local${REPO_NAME^}s = await _localDataSource.getAll${REPO_NAME^}s();
        return Right(local${REPO_NAME^}s);
      } on CacheException {
        return Left(CacheFailure());
      }
    }
  }
  
  @override
  Future<Either<Failure, ${REPO_NAME^}>> create${REPO_NAME^}(${REPO_NAME^} ${REPO_NAME}) async {
    if (await _networkInfo.isConnected) {
      try {
        final ${REPO_NAME}Model = ${REPO_NAME^}Model(
          id: ${REPO_NAME}.id,
        );
        final created${REPO_NAME^} = await _remoteDataSource.create${REPO_NAME^}(${REPO_NAME}Model);
        await _localDataSource.cache${REPO_NAME^}(created${REPO_NAME^});
        return Right(created${REPO_NAME^});
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }
  
  @override
  Future<Either<Failure, ${REPO_NAME^}>> update${REPO_NAME^}(${REPO_NAME^} ${REPO_NAME}) async {
    if (await _networkInfo.isConnected) {
      try {
        final ${REPO_NAME}Model = ${REPO_NAME^}Model(
          id: ${REPO_NAME}.id,
        );
        final updated${REPO_NAME^} = await _remoteDataSource.update${REPO_NAME^}(${REPO_NAME}Model);
        await _localDataSource.cache${REPO_NAME^}(updated${REPO_NAME^});
        return Right(updated${REPO_NAME^});
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }
  
  @override
  Future<Either<Failure, bool>> delete${REPO_NAME^}(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final result = await _remoteDataSource.delete${REPO_NAME^}(id);
        await _localDataSource.remove${REPO_NAME^}(id);
        return Right(result);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(NetworkFailure());
    }
  }
}
EOL

echo "تم إنشاء المستودع ومصادر البيانات بنجاح!"