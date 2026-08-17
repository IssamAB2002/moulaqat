import 'package:flutter/material.dart';
import 'package:moulaqat/app/routes.dart';
import 'package:moulaqat/models/user_model.dart';
import 'package:moulaqat/pages/auth/login_page.dart';
import 'package:moulaqat/pages/core/home_page.dart';
import 'package:moulaqat/services/auth_service.dart';
import 'package:moulaqat/theme/app_theme.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AuthService _authService;

  @override
  void initState() {
    super.initState();
    _authService = AuthService();
  }

  @override
  Widget build(BuildContext context) {

    return StreamBuilder<User?>(
      stream: _authService.authStateChanges(),
      builder: (context, snapshot) {
        // Show loading screen while waiting for auth state
        if (snapshot.connectionState == ConnectionState.waiting ||
            snapshot.connectionState == ConnectionState.none) {
          return MaterialApp(
            title: 'Weekend Meetups',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            home: const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }

        // Determine which screen to show based on auth state
        Widget initialScreen;
        if (snapshot.hasData && snapshot.data != null) {
          initialScreen = const HomePage();
        } else {
          initialScreen = const LoginPage();
        }

        return MaterialApp(
          title: 'Weekend Meetups',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: initialScreen,
          onGenerateRoute: (settings) {
            return AppRoutes.generateRoute(settings);
          },
        );
      },
    );
  }
}