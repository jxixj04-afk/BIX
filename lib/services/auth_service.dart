import 'package:bix/services/api_service.dart';
import 'package:bix/services/storage_service.dart';
import 'package:bix/core/di/dependency_injection.dart';

class AuthService {
  final ApiService _apiService = getIt<ApiService>();
  final StorageService _storageService = getIt<StorageService>();
  
  static const String _tokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';
  
  Future<bool> isLoggedIn() async {
    final token = await _storageService.getString(_tokenKey);
    return token != null && token.isNotEmpty;
  }
  
  Future<void> login(String username, String password) async {
    try {
      final response = await _apiService.post('/auth/login', data: {
        'username': username,
        'password': password,
      });
      
      final token = response.data['token'];
      final userId = response.data['user_id'];
      
      await _storageService.setString(_tokenKey, token);
      await _storageService.setString(_userIdKey, userId);
      
      _apiService.addAuthToken(token);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
  
  Future<void> register(String username, String email, String password) async {
    try {
      await _apiService.post('/auth/register', data: {
        'username': username,
        'email': email,
        'password': password,
      });
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }
  
  Future<void> logout() async {
    await _storageService.remove(_tokenKey);
    await _storageService.remove(_userIdKey);
    _apiService.removeAuthToken();
  }
  
  Future<String?> getUserId() async {
    return _storageService.getString(_userIdKey);
  }
}