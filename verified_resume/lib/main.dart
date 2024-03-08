import 'package:verified_resume/home.dart';
import 'package:verified_resume/pages/bottom_navigation.dart';
import 'package:flutter/material.dart';
import 'package:verified_resume/cards.dart';
import 'package:verified_resume/models/user.dart';
import 'package:verified_resume/business/user_service.dart';
import 'package:verified_resume/login.dart';
import 'package:verified_resume/fail.dart';


void main() {
  runApp(const myApp());
}

class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

// void main() {
//   final UserService _userService = UserService();

//   runApp(MaterialApp(
//     title: 'Login Demo',
//     theme: ThemeData(
//       primarySwatch: Colors.blue,
//     ),
//     initialRoute: '/home',
//     routes: {
//       '/login': (context) => LoginPage(),
//       '/fail': (context) => FailPage(),
//       '/home': (context) => HomePage(userService: _userService), 
//     },
//   ));
// }
