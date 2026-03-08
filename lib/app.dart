import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'modules/splash/splash_screen.dart';
import 'modules/start/get_started_screen.dart';
import 'modules/auth/login/login_screen.dart';
import 'modules/auth/register/register_screen.dart';
import 'modules/home/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.getStarted: (_) => const GetStartedScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.register: (_) => const RegisterScreen(),
        AppRoutes.home: (_) => const HomeScreen(),
      },
    );
  }
}