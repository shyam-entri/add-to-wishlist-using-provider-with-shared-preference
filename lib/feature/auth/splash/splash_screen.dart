import 'dart:async';

import 'package:flutter/material.dart';
import 'package:local_storage_sample/feature/auth/login/ui/login_screen.dart';
import 'package:local_storage_sample/feature/product_list/ui/product_list_screen.dart';
import 'package:local_storage_sample/settings/session_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 3));

    bool isLoggedIn = await SessionManager.isLoggedIn();

    if (mounted) {
      if (isLoggedIn) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ProductListScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.network(
          'https://logos-world.net/wp-content/uploads/2020/11/Flipkart-Logo-2015-present.jpg',
          height: 150,
        ),
      ),
    );
  }
}
