#!/bin/bash

# تثبيت التبعيات
echo "تثبيت التبعيات..."
flutter pub get

# تحليل الكود
echo "تحليل الكود..."
flutter analyze

# تنسيق الكود
echo "تنسيق الكود..."
dart format lib

echo "تم تحليل وتنسيق الكود بنجاح!"