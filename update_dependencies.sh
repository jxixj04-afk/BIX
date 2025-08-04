#!/bin/bash

# تحديث التبعيات
echo "تحديث التبعيات..."
flutter pub upgrade

# تنظيف المشروع
echo "تنظيف المشروع..."
flutter clean

# إعادة تثبيت التبعيات
echo "إعادة تثبيت التبعيات..."
flutter pub get

echo "تم تحديث التبعيات بنجاح!"