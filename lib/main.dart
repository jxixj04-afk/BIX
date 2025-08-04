import 'package:flutter/material.dart';
import 'package:bix/features/auth/presentation/screens/splash_screen.dart';
import 'package:bix/core/theme/app_theme.dart';
import 'package:bix/core/di/dependency_injection.dart';
import 'package:bix/core/routes/app_routes.dart';
import 'package:bix/core/constants/app_constants.dart';
import 'package:timeago/timeago.dart' as timeago;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependencies
  await setupDependencies();
  
  // Configure timeago
  timeago.setLocaleMessages('ar', timeago.ArMessages());
  
  runApp(const BixApp());
}

class BixApp extends StatelessWidget {
  const BixApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: '/',
      routes: AppRoutes.routes,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      onUnknownRoute: AppRoutes.onUnknownRoute,
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
    );
  }
}