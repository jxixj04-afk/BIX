import 'package:flutter/material.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:bix/services/auth_service.dart';
import 'package:bix/services/video_service.dart';
import 'package:bix/features/auth/presentation/screens/login_screen.dart';
import 'package:bix/features/profile/presentation/widgets/profile_header.dart';
import 'package:bix/features/profile/presentation/widgets/profile_stats.dart';
import 'package:bix/features/profile/presentation/widgets/video_grid.dart';

/// شاشة الملف الشخصي
class ProfileScreen extends StatefulWidget {
  /// مسار الشاشة
  static const String routeName = '/profile';
  
  /// معرف المستخدم (اختياري، إذا كان فارغاً يعرض الملف الشخصي للمستخدم الحالي)
  final String? userId;
  
  /// إنشاء شاشة الملف الشخصي
  const ProfileScreen({
    Key? key,
    this.userId,
  }) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  final AuthService _authService = getIt<AuthService>();
  final VideoService _videoService = getIt<VideoService>();
  
  late TabController _tabController;
  
  Map<String, dynamic>? _userProfile;
  List<Map<String, dynamic>> _userVideos = [];
  List<Map<String, dynamic>> _likedVideos = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isCurrentUser = false;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadUserProfile();
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  
  Future<void> _loadUserProfile() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    
    try {
      // تحديد ما إذا كان الملف الشخصي للمستخدم الحالي
      final currentUserId = await _authService.getUserId();
      final targetUserId = widget.userId ?? currentUserId;
      
      if (targetUserId == null) {
        // المستخدم غير مسجل الدخول
        Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
        return;
      }
      
      _isCurrentUser = targetUserId == currentUserId;
      
      // تحميل بيانات المستخدم (هنا نفترض وجود دالة في الخدمة)
      // في التطبيق الحقيقي، يجب إضافة هذه الدالة إلى خدمة المستخدم
      _userProfile = {
        'id': targetUserId,
        'username': 'user_$targetUserId',
        'avatar_url': null,
        'bio': 'مرحباً بكم في حسابي على Bix!',
        'followers_count': 1250,
        'following_count': 420,
        'likes_count': 8500,
        'videos_count': 25,
      };
      
      // تحميل فيديوهات المستخدم
      _userVideos = await _videoService.getUserVideos(targetUserId);
      
      // تحميل الفيديوهات المعجب بها (إذا كان المستخدم الحالي)
      if (_isCurrentUser) {
        // في التطبيق الحقيقي، يجب إضافة هذه الدالة إلى خدمة الفيديو
        _likedVideos = [];
      }
      
      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'فشل تحميل الملف الشخصي: ${e.toString()}';
        _isLoading = false;
      });
    }
  }
  
  Future<void> _logout() async {
    try {
      await _authService.logout();
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('فشل تسجيل الخروج: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    
    if (_errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadUserProfile,
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }
    
    if (_userProfile == null) {
      return const Scaffold(
        body: Center(
          child: Text('لم يتم العثور على المستخدم'),
        ),
      );
    }
    
    return Scaffold(
      appBar: AppBar(
        title: Text('@${_userProfile!['username']}'),
        actions: [
          if (_isCurrentUser)
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                // فتح شاشة الإعدادات
              },
            ),
          if (_isCurrentUser)
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: _logout,
            ),
        ],
      ),
      body: Column(
        children: [
          // معلومات الملف الشخصي
          ProfileHeader(
            user: _userProfile!,
            isCurrentUser: _isCurrentUser,
          ),
          
          // إحصائيات المستخدم
          ProfileStats(
            followersCount: _userProfile!['followers_count'],
            followingCount: _userProfile!['following_count'],
            likesCount: _userProfile!['likes_count'],
          ),
          
          // أزرار التفاعل
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: _isCurrentUser
                ? ElevatedButton(
                    onPressed: () {
                      // تحرير الملف الشخصي
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(40),
                    ),
                    child: const Text('تحرير الملف الشخصي'),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            // متابعة المستخدم
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                          child: const Text('متابعة'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.message),
                        onPressed: () {
                          // إرسال رسالة
                        },
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.grey[200],
                        ),
                      ),
                    ],
                  ),
          ),
          
          // تبويبات الفيديوهات
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(icon: Icon(Icons.grid_on)),
              Tab(icon: Icon(Icons.favorite_border)),
            ],
          ),
          
          // محتوى التبويبات
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // شبكة الفيديوهات
                VideoGrid(videos: _userVideos),
                
                // الفيديوهات المعجب بها
                _isCurrentUser
                    ? VideoGrid(videos: _likedVideos)
                    : const Center(
                        child: Text('هذا القسم خاص بالمستخدم فقط'),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}