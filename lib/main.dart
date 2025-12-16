import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ovchi/views/auth/create_account_page.dart';
import 'package:ovchi/views/auth/login_page.dart';
import 'package:ovchi/views/bottonNav/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ovchi App',
      theme: ThemeData(
        fontFamily: 'CormorantGaramond-VariableFont_wght',
        colorScheme: .fromSeed(seedColor: Color(0xFFEAF4F8)),
      ),
      routes: {
        "/login": (context) => const LoginPage(),
        "/signup": (context) => const CreateAccountPage(),
        '/home': (context) => const HomePage(),
      },
      home: LoginPage(),
    );
  }
}
