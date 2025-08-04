#!/bin/bash

# إنشاء جميع الملفات الأساسية
echo "إنشاء جميع الملفات الأساسية"

# تنفيذ السكربتات
./create_project_structure.sh
./create_gitignore.sh
./create_pubspec.sh
./create_analysis_options.sh
./create_readme.sh
./create_license.sh
./create_contributing.sh
./create_changelog.sh
./create_code_of_conduct.sh

# إنشاء المجلدات للوثائق
mkdir -p docs

# إنشاء الوثائق
./create_doc.sh technical_specification
./create_doc.sh api_specification
./create_doc.sh database_schema
./create_doc.sh roadmap
./create_doc.sh project_structure

echo "تم إنشاء جميع الملفات الأساسية بنجاح!"