#!/bin/bash

# التحقق من وجود اسم المزود والميزة
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "الرجاء تحديد اسم المزود واسم الميزة"
  echo "مثال: ./create_provider.sh user auth"
  exit 1
fi

PROVIDER_NAME=$1
FEATURE_NAME=$2
PROVIDER_PATH="lib/features/$FEATURE_NAME/presentation/providers"

# إنشاء المجلد إذا لم يكن موجوداً
mkdir -p "$PROVIDER_PATH"

# إنشاء ملف المزود
echo "إنشاء ملف المزود: ${PROVIDER_NAME}_provider.dart"

# إنشاء محتوى ملف المزود
cat > "$PROVIDER_PATH/${PROVIDER_NAME}_provider.dart" << EOL
import 'package:flutter/material.dart';
import 'package:bix/domain/entities/${PROVIDER_NAME}.dart';
import 'package:bix/domain/usecases/get_${PROVIDER_NAME}.dart';
import 'package:bix/core/error/failures.dart';

/// حالة مزود ${PROVIDER_NAME^}
enum ${PROVIDER_NAME^}State {
  /// حالة التحميل الأولي
  initial,
  
  /// حالة التحميل
  loading,
  
  /// حالة النجاح
  loaded,
  
  /// حالة الخطأ
  error,
}

/// مزود ${PROVIDER_NAME^}
class ${PROVIDER_NAME^}Provider extends ChangeNotifier {
  final Get${PROVIDER_NAME^} _get${PROVIDER_NAME^};
  
  /// حالة المزود الحالية
  ${PROVIDER_NAME^}State _state = ${PROVIDER_NAME^}State.initial;
  
  /// ${PROVIDER_NAME^} الحالي
  ${PROVIDER_NAME^}? _${PROVIDER_NAME};
  
  /// رسالة الخطأ
  String _errorMessage = '';
  
  /// الحصول على حالة المزود الحالية
  ${PROVIDER_NAME^}State get state => _state;
  
  /// الحصول على ${PROVIDER_NAME^} الحالي
  ${PROVIDER_NAME^}? get ${PROVIDER_NAME} => _${PROVIDER_NAME};
  
  /// الحصول على رسالة الخطأ
  String get errorMessage => _errorMessage;
  
  /// إنشاء مزود ${PROVIDER_NAME^}
  ${PROVIDER_NAME^}Provider(this._get${PROVIDER_NAME^});
  
  /// تحميل ${PROVIDER_NAME^} بواسطة المعرف
  Future<void> load${PROVIDER_NAME^}(String id) async {
    _state = ${PROVIDER_NAME^}State.loading;
    notifyListeners();
    
    final result = await _get${PROVIDER_NAME^}(Get${PROVIDER_NAME^}Params(id: id));
    
    result.fold(
      (failure) {
        _state = ${PROVIDER_NAME^}State.error;
        _errorMessage = _mapFailureToMessage(failure);
      },
      (${PROVIDER_NAME}) {
        _state = ${PROVIDER_NAME^}State.loaded;
        _${PROVIDER_NAME} = ${PROVIDER_NAME};
      },
    );
    
    notifyListeners();
  }
  
  /// تحويل الفشل إلى رسالة
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'حدث خطأ في الخادم';
      case CacheFailure:
        return 'حدث خطأ في التخزين المؤقت';
      case NetworkFailure:
        return 'تحقق من اتصالك بالإنترنت';
      case AuthFailure:
        return 'حدث خطأ في المصادقة';
      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}
EOL

echo "تم إنشاء المزود بنجاح!"