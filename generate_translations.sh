#!/bin/bash

# تثبيت التبعيات
echo "تثبيت التبعيات..."
flutter pub get

# إنشاء ملفات الترجمة
echo "إنشاء ملفات الترجمة..."
flutter pub run intl_translation:extract_to_arb --output-dir=lib/l10n lib/localization/app_localizations.dart

# تحويل ملفات ARB إلى Dart
echo "تحويل ملفات ARB إلى Dart..."
flutter pub run intl_translation:generate_from_arb --output-dir=lib/l10n --no-use-deferred-loading lib/localization/app_localizations.dart lib/l10n/intl_*.arb

echo "تم إنشاء ملفات الترجمة بنجاح!"