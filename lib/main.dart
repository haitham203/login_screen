import 'package:flutter/material.dart';
import 'package:haithem_login_screen/theme/app_theme.dart';
import 'package:haithem_login_screen/pages/login_page.dart';
import 'package:haithem_login_screen/pages/users_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Screen',
      theme: AppTheme.light(),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/users': (context) => const UsersPage(),
      },
    );
  }
}