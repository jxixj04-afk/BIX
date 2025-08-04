import 'package:get_it/get_it.dart';
import 'package:bix/services/api_service.dart';
import 'package:bix/services/auth_service.dart';
import 'package:bix/services/storage_service.dart';
import 'package:bix/services/video_service.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Services
  getIt.registerSingleton<ApiService>(ApiService());
  getIt.registerSingleton<AuthService>(AuthService());
  getIt.registerSingleton<StorageService>(StorageService());
  getIt.registerSingleton<VideoService>(VideoService());
  
  // Repositories
  // TODO: Register repositories
  
  // Use cases
  // TODO: Register use cases
  
  // View Models
  // TODO: Register view models
}