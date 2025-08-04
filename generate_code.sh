#!/bin/bash

# تثبيت التبعيات
echo "تثبيت التبعيات..."
flutter pub get

# توليد الكود
echo "توليد الكود..."
flutter pub run build_runner build --delete-conflicting-outputs

echo "تم توليد الكود بنجاح!"