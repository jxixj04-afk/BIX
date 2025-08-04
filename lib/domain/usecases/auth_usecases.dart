import 'package:bix/domain/entities/user.dart';
import 'package:bix/domain/repositories/user_repository.dart';

/// حالة استخدام تسجيل الدخول
class LoginUseCase {
  final UserRepository _repository;
  
  LoginUseCase(this._repository);
  
  /// تنفيذ تسجيل الدخول
  Future<User> execute(String username, String password) {
    return _repository.login(username, password);
  }
}

/// حالة استخدام تسجيل مستخدم جديد
class RegisterUseCase {
  final UserRepository _repository;
  
  RegisterUseCase(this._repository);
  
  /// تنفيذ تسجيل مستخدم جديد
  Future<User> execute(String username, String email, String password) {
    return _repository.register(username, email, password);
  }
}

/// حالة استخدام تسجيل الخروج
class LogoutUseCase {
  final UserRepository _repository;
  
  LogoutUseCase(this._repository);
  
  /// تنفيذ تسجيل الخروج
  Future<void> execute() {
    return _repository.logout();
  }
}

/// حالة استخدام التحقق من حالة تسجيل الدخول
class CheckAuthStatusUseCase {
  final UserRepository _repository;
  
  CheckAuthStatusUseCase(this._repository);
  
  /// تنفيذ التحقق من حالة تسجيل الدخول
  Future<bool> execute() {
    return _repository.isLoggedIn();
  }
}