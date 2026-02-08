import 'package:epathosoft/module/authentication/view/login_screen.dart';
import 'package:epathosoft/module/home_screen/view/main_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ePathoSoft',
      home: LoginScreen(),
      routes: {
         "/MainScreen": (context) => MainScreen(),

        "/LoginScreen": (context) => LoginScreen()
        },
    );
  }
}
