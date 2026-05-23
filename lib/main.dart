import 'package:dart_project/homepage.dart';
import 'package:dart_project/login_view.dart';
import 'package:dart_project/register_view.dart';
import 'package:dart_project/views/dashboard.dart';
import 'package:dart_project/views/verify_email_view.dart';
import 'package:flutter/material.dart';

void main() async {
  runApp(
    MaterialApp(
      title: "My Notes",
      home: HomePage(),
      theme: ThemeData(primaryColor: Colors.red),
      routes: {
        '/login/': (context) => const LoginView(),
        '/register/': (context) => const RegisterView(),
        '/verify/': (context) => const VerifyEmailView(),
        '/dashboard/': (context) => const Dashboard(),
      },
    ),
  );
}
