#!/bin/bash

# إنشاء هيكل المشروع
echo "إنشاء هيكل المشروع"

# إنشاء المجلدات الرئيسية
mkdir -p lib/core/{constants,di,error,network,routes,theme,usecases}
mkdir -p lib/data/{datasources,models,repositories}
mkdir -p lib/domain/{entities,repositories,usecases}
mkdir -p lib/features/{auth,feed,create,profile,discover,inbox,comments,home}/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,screens,widgets}}
mkdir -p lib/services
mkdir -p assets/{images,icons,animations,fonts}
mkdir -p test/{unit,widget,integration}
mkdir -p docs

# إنشاء ملفات الخدمات
touch lib/services/api_service.dart
touch lib/services/auth_service.dart
touch lib/services/storage_service.dart
touch lib/services/video_service.dart

# إنشاء ملفات الأساسية
touch lib/core/constants/app_constants.dart
touch lib/core/di/dependency_injection.dart
touch lib/core/error/failures.dart
touch lib/core/error/exceptions.dart
touch lib/core/network/network_info.dart
touch lib/core/routes/app_routes.dart
touch lib/core/theme/app_theme.dart
touch lib/core/usecases/usecase.dart

# إنشاء ملف main.dart
touch lib/main.dart

# إنشاء ملفات الشاشات الرئيسية
touch lib/features/auth/presentation/screens/login_screen.dart
touch lib/features/auth/presentation/screens/register_screen.dart
touch lib/features/auth/presentation/screens/splash_screen.dart
touch lib/features/home/presentation/screens/home_screen.dart
touch lib/features/feed/presentation/screens/feed_screen.dart
touch lib/features/profile/presentation/screens/profile_screen.dart
touch lib/features/discover/presentation/screens/discover_screen.dart
touch lib/features/create/presentation/screens/create_screen.dart
touch lib/features/create/presentation/screens/edit_screen.dart
touch lib/features/inbox/presentation/screens/inbox_screen.dart
touch lib/features/inbox/presentation/screens/notifications_screen.dart
touch lib/features/inbox/presentation/screens/messages_screen.dart
touch lib/features/comments/presentation/screens/comments_screen.dart

# إنشاء ملفات الويدجت الرئيسية
touch lib/features/feed/presentation/widgets/video_player_widget.dart
touch lib/features/feed/presentation/widgets/video_controls_widget.dart
touch lib/features/feed/presentation/widgets/video_info_widget.dart
touch lib/features/profile/presentation/widgets/profile_header_widget.dart
touch lib/features/profile/presentation/widgets/video_grid_widget.dart
touch lib/features/discover/presentation/widgets/search_bar_widget.dart
touch lib/features/discover/presentation/widgets/trending_widget.dart
touch lib/features/create/presentation/widgets/camera_widget.dart
touch lib/features/create/presentation/widgets/video_editor_widget.dart
touch lib/features/comments/presentation/widgets/comment_item_widget.dart
touch lib/features/comments/presentation/widgets/comment_input_widget.dart

# إنشاء ملفات المزودين الرئيسية
touch lib/features/auth/presentation/providers/auth_provider.dart
touch lib/features/feed/presentation/providers/feed_provider.dart
touch lib/features/profile/presentation/providers/profile_provider.dart
touch lib/features/discover/presentation/providers/discover_provider.dart
touch lib/features/create/presentation/providers/create_provider.dart
touch lib/features/inbox/presentation/providers/inbox_provider.dart
touch lib/features/comments/presentation/providers/comments_provider.dart

echo "تم إنشاء هيكل المشروع بنجاح!"