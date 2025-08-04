# هيكل مشروع Bix

## نظرة عامة

يتبع مشروع Bix هيكلاً منظماً يعتمد على مبادئ التصميم النظيف (Clean Architecture) ونمط التصميم المعتمد على الميزات (Feature-Driven Design). هذا الهيكل يسهل التطوير والصيانة والاختبار، ويسمح بالعمل الجماعي الفعال.

## هيكل المجلدات الرئيسي

```
bix/
├── lib/                  # كود المصدر الرئيسي
├── assets/               # الموارد الثابتة (صور، أيقونات، خطوط)
├── test/                 # اختبارات الوحدة والتكامل
├── android/              # تكوين خاص بنظام Android
├── ios/                  # تكوين خاص بنظام iOS
├── web/                  # تكوين خاص بالويب (اختياري)
├── docs/                 # وثائق المشروع
├── scripts/              # نصوص مساعدة للتطوير والنشر
├── pubspec.yaml          # تبعيات المشروع
└── README.md             # وثائق عامة
```

## هيكل مجلد lib

```
lib/
├── core/                 # مكونات أساسية مشتركة
│   ├── constants/        # ثوابت التطبيق
│   ├── errors/           # معالجة الأخطاء
│   ├── network/          # طبقة الشبكة
│   ├── storage/          # تخزين محلي
│   ├── theme/            # سمات التطبيق
│   ├── utils/            # أدوات مساعدة
│   └── widgets/          # ودجات مشتركة
│
├── data/                 # طبقة البيانات
│   ├── models/           # نماذج البيانات
│   ├── repositories/     # تنفيذ المستودعات
│   ├── datasources/      # مصادر البيانات
│   └── mappers/          # محولات البيانات
│
├── domain/               # طبقة المجال
│   ├── entities/         # كيانات المجال
│   ├── repositories/     # واجهات المستودعات
│   └── usecases/         # حالات الاستخدام
│
├── features/             # ميزات التطبيق
│   ├── auth/             # المصادقة
│   │   ├── presentation/ # واجهة المستخدم
│   │   │   ├── screens/  # شاشات
│   │   │   ├── widgets/  # ودجات خاصة بالميزة
│   │   │   └── bloc/     # إدارة الحالة
│   │   ├── domain/       # منطق الأعمال
│   │   └── data/         # مصادر البيانات
│   │
│   ├── feed/             # تغذية الفيديو
│   ├── create/           # إنشاء فيديو
│   ├── profile/          # ملف المستخدم
│   ├── search/           # البحث
│   ├── notifications/    # الإشعارات
│   └── settings/         # الإعدادات
│
├── services/             # خدمات التطبيق
│   ├── api_service.dart  # خدمة API
│   ├── auth_service.dart # خدمة المصادقة
│   ├── storage_service.dart # خدمة التخزين
│   └── video_service.dart # خدمة الفيديو
│
├── di/                   # حقن التبعيات
│   └── dependency_injection.dart
│
├── app.dart              # تكوين التطبيق
└── main.dart             # نقطة الدخول
```

## تفاصيل المكونات الرئيسية

### طبقة Core

تحتوي على المكونات الأساسية المشتركة بين جميع أجزاء التطبيق.

#### Constants

```dart
// lib/core/constants/app_constants.dart
class AppConstants {
  static const String appName = 'Bix';
  static const String apiBaseUrl = 'https://api.bix.dev/api/v1';
  static const int videoMaxDuration = 60; // بالثواني
  static const int commentMaxLength = 150;
  static const int bioMaxLength = 80;
}

// lib/core/constants/asset_paths.dart
class AssetPaths {
  static const String logo = 'assets/images/logo.png';
  static const String defaultAvatar = 'assets/images/default_avatar.png';
  static const String loadingAnimation = 'assets/animations/loading.json';
}
```

#### Network

```dart
// lib/core/network/api_client.dart
import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;
  
  ApiClient(this._dio) {
    _dio.options.baseUrl = AppConstants.apiBaseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 5);
    _dio.options.receiveTimeout = const Duration(seconds: 3);
    
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }
  
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) {
    return _dio.get(path, queryParameters: queryParameters);
  }
  
  Future<Response> post(String path, {dynamic data, Map<String, dynamic>? queryParameters}) {
    return _dio.post(path, data: data, queryParameters: queryParameters);
  }
  
  // ... باقي الطرق
}
```

#### Theme

```dart
// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // Colors
  static const Color primaryColor = Color(0xFF00BFA5);
  static const Color secondaryColor = Color(0xFF1DE9B6);
  static const Color accentColor = Color(0xFFFF4081);
  
  // Light Theme
  static final ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
    ),
    // ... باقي التكوين
  );
  
  // Dark Theme
  static final ThemeData darkTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      secondary: secondaryColor,
    ),
    // ... باقي التكوين
  );
}
```

### طبقة Data

تحتوي على نماذج البيانات ومصادر البيانات وتنفيذ المستودعات.

#### Models

```dart
// lib/data/models/user_model.dart
class UserModel {
  final String id;
  final String username;
  final String? email;
  final String? bio;
  final String? avatarUrl;
  final int followersCount;
  final int followingCount;
  final int likesCount;
  final int videosCount;
  final bool isFollowing;
  final DateTime createdAt;
  
  UserModel({
    required this.id,
    required this.username,
    this.email,
    this.bio,
    this.avatarUrl,
    this.followersCount = 0,
    this.followingCount = 0,
    this.likesCount = 0,
    this.videosCount = 0,
    this.isFollowing = false,
    required this.createdAt,
  });
  
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      bio: json['bio'],
      avatarUrl: json['avatar_url'],
      followersCount: json['followers_count'] ?? 0,
      followingCount: json['following_count'] ?? 0,
      likesCount: json['likes_count'] ?? 0,
      videosCount: json['videos_count'] ?? 0,
      isFollowing: json['is_following'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'bio': bio,
      'avatar_url': avatarUrl,
      'followers_count': followersCount,
      'following_count': followingCount,
      'likes_count': likesCount,
      'videos_count': videosCount,
      'is_following': isFollowing,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

// lib/data/models/video_model.dart
class VideoModel {
  final String id;
  final UserModel user;
  final String description;
  final List<String> hashtags;
  final SoundModel? sound;
  final double duration;
  final String coverUrl;
  final String videoUrl;
  final int viewsCount;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final bool isLiked;
  final DateTime createdAt;
  
  VideoModel({
    required this.id,
    required this.user,
    required this.description,
    required this.hashtags,
    this.sound,
    required this.duration,
    required this.coverUrl,
    required this.videoUrl,
    this.viewsCount = 0,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.isLiked = false,
    required this.createdAt,
  });
  
  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      user: UserModel.fromJson(json['user']),
      description: json['description'],
      hashtags: List<String>.from(json['hashtags'] ?? []),
      sound: json['sound'] != null ? SoundModel.fromJson(json['sound']) : null,
      duration: json['duration']?.toDouble() ?? 0.0,
      coverUrl: json['cover_url'],
      videoUrl: json['video_url'],
      viewsCount: json['views_count'] ?? 0,
      likesCount: json['likes_count'] ?? 0,
      commentsCount: json['comments_count'] ?? 0,
      sharesCount: json['shares_count'] ?? 0,
      isLiked: json['is_liked'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
```

#### Repositories

```dart
// lib/data/repositories/user_repository_impl.dart
import 'package:bix/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final ApiClient _apiClient;
  final StorageService _storageService;
  
  UserRepositoryImpl(this._apiClient, this._storageService);
  
  @override
  Future<UserModel> getUserById(String id) async {
    try {
      final response = await _apiClient.get('/users/$id');
      return UserModel.fromJson(response.data['data']['user']);
    } catch (e) {
      throw ServerException(message: 'فشل في الحصول على معلومات المستخدم');
    }
  }
  
  @override
  Future<bool> followUser(String id) async {
    try {
      final response = await _apiClient.post('/users/$id/follow');
      return response.data['data']['is_following'];
    } catch (e) {
      throw ServerException(message: 'فشل في متابعة المستخدم');
    }
  }
  
  // ... باقي الطرق
}
```

### طبقة Domain

تحتوي على منطق الأعمال الأساسي وواجهات المستودعات وحالات الاستخدام.

#### Entities

```dart
// lib/domain/entities/user.dart
class User {
  final String id;
  final String username;
  final String? bio;
  final String? avatarUrl;
  final int followersCount;
  final int followingCount;
  final bool isFollowing;
  
  User({
    required this.id,
    required this.username,
    this.bio,
    this.avatarUrl,
    this.followersCount = 0,
    this.followingCount = 0,
    this.isFollowing = false,
  });
}
```

#### Repositories

```dart
// lib/domain/repositories/user_repository.dart
abstract class UserRepository {
  Future<User> getUserById(String id);
  Future<List<User>> getFollowers(String id, {String? cursor, int limit = 20});
  Future<List<User>> getFollowing(String id, {String? cursor, int limit = 20});
  Future<bool> followUser(String id);
  Future<bool> unfollowUser(String id);
  Future<User> updateProfile({String? bio, File? avatar});
}
```

#### Use Cases

```dart
// lib/domain/usecases/follow_user.dart
class FollowUser {
  final UserRepository repository;
  
  FollowUser(this.repository);
  
  Future<bool> call(String userId) {
    return repository.followUser(userId);
  }
}
```

### طبقة Features

تنظم الكود حسب ميزات التطبيق، حيث تحتوي كل ميزة على طبقات العرض والمجال والبيانات الخاصة بها.

#### Auth Feature

```dart
// lib/features/auth/presentation/screens/login_screen.dart
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الدخول'),
      ),
      body: BlocProvider(
        create: (context) => getIt<AuthBloc>(),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccess) {
              Navigator.of(context).pushReplacementNamed('/feed');
            } else if (state is AuthFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ... حقول النموذج
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthBloc>().add(
                            LoginRequested(
                              username: _usernameController.text,
                              password: _passwordController.text,
                            ),
                          );
                        }
                      },
                      child: state is AuthLoading
                          ? const CircularProgressIndicator()
                          : const Text('تسجيل الدخول'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
```

#### Feed Feature

```dart
// lib/features/feed/presentation/screens/feed_screen.dart
class FeedScreen extends StatefulWidget {
  const FeedScreen({Key? key}) : super(key: key);

  @override
  _FeedScreenState createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'For You'),
              Tab(text: 'Following'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                ForYouFeed(),
                FollowingFeed(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// lib/features/feed/presentation/widgets/video_player_widget.dart
class VideoPlayerWidget extends StatefulWidget {
  final VideoModel video;
  
  const VideoPlayerWidget({Key? key, required this.video}) : super(key: key);

  @override
  _VideoPlayerWidgetState createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;
  
  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.video.videoUrl)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true);
        _isPlaying = true;
      });
  }
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isPlaying ? _controller.pause() : _controller.play();
          _isPlaying = !_isPlaying;
        });
      },
      child: Stack(
        children: [
          // ... عناصر واجهة المستخدم
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

### طبقة Services

توفر خدمات مشتركة للتطبيق مثل الاتصال بالـ API والمصادقة والتخزين.

```dart
// lib/services/api_service.dart
class ApiService {
  final Dio _dio;
  
  ApiService(this._dio);
  
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) {
    return _dio.get(path, queryParameters: queryParameters);
  }
  
  Future<Response> post(String path, {dynamic data, Map<String, dynamic>? queryParameters}) {
    return _dio.post(path, data: data, queryParameters: queryParameters);
  }
  
  // ... باقي الطرق
}

// lib/services/auth_service.dart
class AuthService {
  final ApiService _apiService;
  final StorageService _storageService;
  
  AuthService(this._apiService, this._storageService);
  
  Future<bool> isLoggedIn() async {
    final token = await _storageService.getString('auth_token');
    return token != null && token.isNotEmpty;
  }
  
  Future<UserModel> login(String username, String password) async {
    try {
      final response = await _apiService.post('/auth/login', data: {
        'username_or_email': username,
        'password': password,
      });
      
      final token = response.data['data']['token'];
      final user = UserModel.fromJson(response.data['data']['user']);
      
      await _storageService.setString('auth_token', token);
      await _storageService.setString('user_id', user.id);
      
      return user;
    } catch (e) {
      throw AuthException(message: 'فشل تسجيل الدخول');
    }
  }
  
  // ... باقي الطرق
}
```

### حقن التبعيات

```dart
// lib/di/dependency_injection.dart
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // External
  final dio = Dio();
  final sharedPreferences = await SharedPreferences.getInstance();
  
  // Core
  getIt.registerLazySingleton(() => dio);
  getIt.registerLazySingleton(() => sharedPreferences);
  
  // Services
  getIt.registerLazySingleton(() => ApiService(getIt()));
  getIt.registerLazySingleton(() => StorageService(getIt()));
  getIt.registerLazySingleton(() => AuthService(getIt(), getIt()));
  getIt.registerLazySingleton(() => VideoService(getIt()));
  
  // Repositories
  getIt.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(getIt(), getIt()));
  getIt.registerLazySingleton<VideoRepository>(() => VideoRepositoryImpl(getIt()));
  getIt.registerLazySingleton<FeedRepository>(() => FeedRepositoryImpl(getIt()));
  
  // Use Cases
  getIt.registerLazySingleton(() => GetFeedVideos(getIt()));
  getIt.registerLazySingleton(() => LikeVideo(getIt()));
  getIt.registerLazySingleton(() => FollowUser(getIt()));
  
  // BLoCs
  getIt.registerFactory(() => AuthBloc(getIt()));
  getIt.registerFactory(() => FeedBloc(getIt()));
  getIt.registerFactory(() => VideoBloc(getIt(), getIt()));
}
```

### نقطة الدخول

```dart
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:bix/app.dart';
import 'package:bix/di/dependency_injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // تهيئة التبعيات
  await setupDependencies();
  
  runApp(const BixApp());
}

// lib/app.dart
class BixApp extends StatelessWidget {
  const BixApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bix',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: FutureBuilder<bool>(
        future: getIt<AuthService>().isLoggedIn(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SplashScreen();
          }
          
          return snapshot.data == true
              ? const FeedScreen()
              : const LoginScreen();
        },
      ),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/feed': (context) => const FeedScreen(),
        '/create': (context) => const CreateVideoScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
```

## هيكل الاختبارات

```
test/
├── core/                 # اختبارات المكونات الأساسية
├── data/                 # اختبارات طبقة البيانات
│   ├── models/           # اختبارات نماذج البيانات
│   └── repositories/     # اختبارات المستودعات
├── domain/               # اختبارات طبقة المجال
│   └── usecases/         # اختبارات حالات الاستخدام
├── features/             # اختبارات الميزات
│   ├── auth/             # اختبارات المصادقة
│   ├── feed/             # اختبارات التغذية
│   └── ...
└── services/             # اختبارات الخدمات
```

## أمثلة على الاختبارات

```dart
// test/features/auth/presentation/bloc/auth_bloc_test.dart
void main() {
  late AuthBloc authBloc;
  late MockAuthService mockAuthService;
  
  setUp(() {
    mockAuthService = MockAuthService();
    authBloc = AuthBloc(mockAuthService);
  });
  
  tearDown(() {
    authBloc.close();
  });
  
  test('الحالة الأولية هي AuthInitial', () {
    expect(authBloc.state, isA<AuthInitial>());
  });
  
  blocTest<AuthBloc, AuthState>(
    'يصدر [AuthLoading, AuthSuccess] عند نجاح تسجيل الدخول',
    build: () {
      when(mockAuthService.login(any, any))
          .thenAnswer((_) async => UserModel(id: '1', username: 'test', createdAt: DateTime.now()));
      return authBloc;
    },
    act: (bloc) => bloc.add(const LoginRequested(username: 'test', password: 'password')),
    expect: () => [
      isA<AuthLoading>(),
      isA<AuthSuccess>(),
    ],
  );
  
  blocTest<AuthBloc, AuthState>(
    'يصدر [AuthLoading, AuthFailure] عند فشل تسجيل الدخول',
    build: () {
      when(mockAuthService.login(any, any))
          .thenThrow(AuthException(message: 'فشل تسجيل الدخول'));
      return authBloc;
    },
    act: (bloc) => bloc.add(const LoginRequested(username: 'test', password: 'password')),
    expect: () => [
      isA<AuthLoading>(),
      isA<AuthFailure>(),
    ],
  );
}
```

## ملخص

هيكل المشروع المقترح يتبع مبادئ التصميم النظيف ونمط التصميم المعتمد على الميزات، مما يوفر:

1. **فصل المسؤوليات**: كل طبقة لها مسؤولية محددة
2. **قابلية الاختبار**: سهولة كتابة اختبارات لكل مكون
3. **قابلية التوسع**: سهولة إضافة ميزات جديدة
4. **قابلية الصيانة**: سهولة فهم وتعديل الكود
5. **عمل جماعي فعال**: يمكن لعدة مطورين العمل على ميزات مختلفة بشكل متوازي

هذا الهيكل مناسب لتطبيق Bix الذي يتطلب قابلية للتوسع والصيانة على المدى الطويل.