import 'package:flutter/material.dart';
import 'package:bix/features/auth/presentation/screens/splash_screen.dart';
import 'package:bix/core/theme/app_theme.dart';
import 'package:bix/core/di/dependency_injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependencies
  await setupDependencies();
  
  runApp(const BixApp());
}

class BixApp extends StatelessWidget {
  const BixApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bix',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}