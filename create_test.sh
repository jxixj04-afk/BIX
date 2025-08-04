#!/bin/bash

# التحقق من وجود اسم الاختبار ونوعه
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "الرجاء تحديد اسم الاختبار ونوعه (unit أو widget أو integration)"
  echo "مثال: ./create_test.sh user_repository unit"
  exit 1
fi

TEST_NAME=$1
TEST_TYPE=$2
TEST_PATH="test"

# التحقق من نوع الاختبار
if [ "$TEST_TYPE" != "unit" ] && [ "$TEST_TYPE" != "widget" ] && [ "$TEST_TYPE" != "integration" ]; then
  echo "نوع الاختبار غير صالح. يجب أن يكون 'unit' أو 'widget' أو 'integration'"
  exit 1
fi

# إنشاء المجلد حسب نوع الاختبار
if [ "$TEST_TYPE" == "unit" ]; then
  TEST_PATH="$TEST_PATH/unit"
elif [ "$TEST_TYPE" == "widget" ]; then
  TEST_PATH="$TEST_PATH/widget"
else
  TEST_PATH="$TEST_PATH/integration"
fi

# إنشاء المجلد إذا لم يكن موجوداً
mkdir -p "$TEST_PATH"

# إنشاء ملف الاختبار
echo "إنشاء ملف الاختبار: ${TEST_NAME}_test.dart"

if [ "$TEST_TYPE" == "unit" ]; then
  # إنشاء محتوى ملف اختبار الوحدة
  cat > "$TEST_PATH/${TEST_NAME}_test.dart" << EOL
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

void main() {
  group('${TEST_NAME^} Tests', () {
    test('should return data when the call is successful', () async {
      // Arrange
      
      // Act
      
      // Assert
      
    });
    
    test('should return error when the call is unsuccessful', () async {
      // Arrange
      
      // Act
      
      // Assert
      
    });
  });
}
EOL
elif [ "$TEST_TYPE" == "widget" ]; then
  # إنشاء محتوى ملف اختبار الويدجت
  cat > "$TEST_PATH/${TEST_NAME}_test.dart" << EOL
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

void main() {
  group('${TEST_NAME^} Widget Tests', () {
    testWidgets('should display correctly when data is loaded', (WidgetTester tester) async {
      // Arrange
      
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Container(),
        ),
      );
      
      // Assert
      
    });
    
    testWidgets('should handle error states correctly', (WidgetTester tester) async {
      // Arrange
      
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Container(),
        ),
      );
      
      // Assert
      
    });
  });
}
EOL
else
  # إنشاء محتوى ملف اختبار التكامل
  cat > "$TEST_PATH/${TEST_NAME}_test.dart" << EOL
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  
  group('${TEST_NAME^} Integration Tests', () {
    testWidgets('should complete the full flow successfully', (WidgetTester tester) async {
      // Arrange
      
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Container(),
        ),
      );
      
      // Navigate through the flow
      
      // Assert
      
    });
  });
}
EOL
fi

echo "تم إنشاء ملف الاختبار بنجاح!"