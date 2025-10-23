import 'dart:async';
import 'package:flutter/material.dart';
import 'package:jules_demo_app/app/views/splash_view.dart';
import 'package:jules_demo_app/app/views/login_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jules Demo App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreenHandler(),
    );
  }
}

class SplashScreenHandler extends StatefulWidget {
  const SplashScreenHandler({super.key});

  @override
  _SplashScreenHandlerState createState() => _SplashScreenHandlerState();
}

class _SplashScreenHandlerState extends State<SplashScreenHandler> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const LoginView(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const SplashView();
  }
}
