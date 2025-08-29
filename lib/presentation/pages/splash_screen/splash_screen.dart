import 'dart:async';
import 'package:flutter/material.dart';
import 'package:github_users_list_app/presentation/pages/user_list_page/user_list_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const UserListPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: SizedBox(
          width: 200,
            height: 200,
            child: Image.asset('assets/images/git_hub_image.png',fit: BoxFit.contain,)),

      ),
    );
  }
}
