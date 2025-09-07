import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:galleria_app/screen/home_screen.dart';
import 'package:galleria_app/screen/intro_screen.dart';
import 'package:galleria_app/screen/signin_screen.dart';

bool show = true;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  show = prefs.getBool('ON_BOARDING') ?? true;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Galleria App',
      theme: ThemeData(
        primaryColor: Colors.blue,
      ),
      home: const SignInScreen(),
    );
  }
}
