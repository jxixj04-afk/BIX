#!/bin/bash

# تثبيت التبعيات
echo "تثبيت التبعيات..."
flutter pub get

# إنشاء الوثائق
echo "إنشاء الوثائق..."
dart doc .

echo "تم إنشاء الوثائق بنجاح في المجلد doc/api/"