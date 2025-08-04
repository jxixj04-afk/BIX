#!/bin/bash

# تنظيف المشروع
echo "تنظيف المشروع..."
flutter clean

# تثبيت التبعيات
echo "تثبيت التبعيات..."
flutter pub get

# بناء نسخة Android
echo "بناء نسخة Android..."
flutter build apk --release

# بناء نسخة iOS (يتطلب جهاز Mac)
if [[ "$OSTYPE" == "darwin"* ]]; then
  echo "بناء نسخة iOS..."
  flutter build ios --release --no-codesign
else
  echo "تخطي بناء نسخة iOS (يتطلب جهاز Mac)"
fi

# بناء نسخة Web
echo "بناء نسخة Web..."
flutter build web --release

echo "تم بناء النسخ بنجاح!"
echo "نسخة Android: build/app/outputs/flutter-apk/app-release.apk"
if [[ "$OSTYPE" == "darwin"* ]]; then
  echo "نسخة iOS: build/ios/iphoneos"
fi
echo "نسخة Web: build/web"