#!/bin/bash

# تثبيت التبعيات
echo "تثبيت التبعيات..."
flutter pub get

# تشغيل الاختبارات
echo "تشغيل الاختبارات..."
flutter test

# تشغيل الاختبارات مع تقرير التغطية
echo "تشغيل الاختبارات مع تقرير التغطية..."
flutter test --coverage

# عرض تقرير التغطية (إذا كان lcov مثبتاً)
if command -v genhtml >/dev/null 2>&1; then
  echo "إنشاء تقرير التغطية HTML..."
  genhtml coverage/lcov.info -o coverage/html
  
  echo "تم إنشاء تقرير التغطية في: coverage/html/index.html"
else
  echo "تخطي إنشاء تقرير التغطية HTML (يتطلب تثبيت lcov)"
fi