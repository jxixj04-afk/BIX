#!/bin/bash

# التحقق من وجود اسم حالة الاستخدام والكيان
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "الرجاء تحديد اسم حالة الاستخدام واسم الكيان"
  echo "مثال: ./create_usecase.sh get_user user"
  exit 1
fi

USECASE_NAME=$1
ENTITY_NAME=$2
USECASE_PATH="lib/domain/usecases"

# إنشاء المجلد إذا لم يكن موجوداً
mkdir -p "$USECASE_PATH"

# إنشاء ملف حالة الاستخدام
echo "إنشاء ملف حالة الاستخدام: ${USECASE_NAME}.dart"

# إنشاء محتوى ملف حالة الاستخدام
cat > "$USECASE_PATH/${USECASE_NAME}.dart" << EOL
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:bix/core/error/failures.dart';
import 'package:bix/core/usecases/usecase.dart';
import 'package:bix/domain/entities/${ENTITY_NAME}.dart';
import 'package:bix/domain/repositories/${ENTITY_NAME}_repository.dart';

/// حالة استخدام ${USECASE_NAME^}
class ${USECASE_NAME^} implements UseCase<${ENTITY_NAME^}, ${USECASE_NAME^}Params> {
  final ${ENTITY_NAME^}Repository _repository;
  
  /// إنشاء حالة استخدام ${USECASE_NAME^}
  ${USECASE_NAME^}(this._repository);
  
  @override
  Future<Either<Failure, ${ENTITY_NAME^}>> call(${USECASE_NAME^}Params params) {
    return _repository.get${ENTITY_NAME^}(params.id);
  }
}

/// معلمات حالة استخدام ${USECASE_NAME^}
class ${USECASE_NAME^}Params extends Equatable {
  /// معرف ${ENTITY_NAME^}
  final String id;
  
  /// إنشاء معلمات حالة استخدام ${USECASE_NAME^}
  const ${USECASE_NAME^}Params({required this.id});
  
  @override
  List<Object> get props => [id];
}
EOL

# إنشاء ملف UseCase العام إذا لم يكن موجوداً
USECASE_INTERFACE_PATH="lib/core/usecases/usecase.dart"
USECASE_INTERFACE_DIR="lib/core/usecases"

if [ ! -f "$USECASE_INTERFACE_PATH" ]; then
  echo "إنشاء ملف واجهة UseCase العام"
  
  # إنشاء المجلد إذا لم يكن موجوداً
  mkdir -p "$USECASE_INTERFACE_DIR"
  
  # إنشاء محتوى ملف واجهة UseCase العام
  cat > "$USECASE_INTERFACE_PATH" << EOL
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:bix/core/error/failures.dart';

/// واجهة حالة استخدام عامة
abstract class UseCase<Type, Params> {
  /// تنفيذ حالة الاستخدام
  Future<Either<Failure, Type>> call(Params params);
}

/// معلمات فارغة لحالات الاستخدام التي لا تتطلب معلمات
class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
EOL
fi

# إنشاء ملف Failure العام إذا لم يكن موجوداً
FAILURE_PATH="lib/core/error/failures.dart"
FAILURE_DIR="lib/core/error"

if [ ! -f "$FAILURE_PATH" ]; then
  echo "إنشاء ملف Failure العام"
  
  # إنشاء المجلد إذا لم يكن موجوداً
  mkdir -p "$FAILURE_DIR"
  
  # إنشاء محتوى ملف Failure العام
  cat > "$FAILURE_PATH" << EOL
import 'package:equatable/equatable.dart';

/// فشل عام
abstract class Failure extends Equatable {
  @override
  List<Object> get props => [];
}

/// فشل الخادم
class ServerFailure extends Failure {}

/// فشل التخزين المؤقت
class CacheFailure extends Failure {}

/// فشل الشبكة
class NetworkFailure extends Failure {}

/// فشل المصادقة
class AuthFailure extends Failure {}

/// فشل المدخلات
class InputFailure extends Failure {
  /// رسالة الخطأ
  final String message;
  
  /// إنشاء فشل المدخلات
  InputFailure(this.message);
  
  @override
  List<Object> get props => [message];
}
EOL
fi

# إنشاء ملف Exception العام إذا لم يكن موجوداً
EXCEPTION_PATH="lib/core/error/exceptions.dart"

if [ ! -f "$EXCEPTION_PATH" ]; then
  echo "إنشاء ملف Exception العام"
  
  # إنشاء محتوى ملف Exception العام
  cat > "$EXCEPTION_PATH" << EOL
/// استثناء الخادم
class ServerException implements Exception {}

/// استثناء التخزين المؤقت
class CacheException implements Exception {}

/// استثناء الشبكة
class NetworkException implements Exception {}

/// استثناء المصادقة
class AuthException implements Exception {}

/// استثناء المدخلات
class InputException implements Exception {
  /// رسالة الخطأ
  final String message;
  
  /// إنشاء استثناء المدخلات
  InputException(this.message);
}
EOL
fi

# إنشاء ملف NetworkInfo إذا لم يكن موجوداً
NETWORK_INFO_PATH="lib/core/network/network_info.dart"
NETWORK_INFO_DIR="lib/core/network"

if [ ! -f "$NETWORK_INFO_PATH" ]; then
  echo "إنشاء ملف NetworkInfo"
  
  # إنشاء المجلد إذا لم يكن موجوداً
  mkdir -p "$NETWORK_INFO_DIR"
  
  # إنشاء محتوى ملف NetworkInfo
  cat > "$NETWORK_INFO_PATH" << EOL
import 'package:connectivity_plus/connectivity_plus.dart';

/// واجهة معلومات الشبكة
abstract class NetworkInfo {
  /// التحقق من اتصال الشبكة
  Future<bool> get isConnected;
}

/// تنفيذ معلومات الشبكة
class NetworkInfoImpl implements NetworkInfo {
  final Connectivity _connectivity;
  
  /// إنشاء معلومات الشبكة
  NetworkInfoImpl(this._connectivity);
  
  @override
  Future<bool> get isConnected async {
    final connectivityResult = await _connectivity.checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }
}
EOL
fi

echo "تم إنشاء حالة الاستخدام والملفات المساعدة بنجاح!"