import 'package:flutter/material.dart';
import 'package:verified_resume/cards.dart';
import 'package:verified_resume/models/user.dart';
import 'package:verified_resume/business/user_service.dart';
import 'package:verified_resume/login.dart';
import 'package:verified_resume/fail.dart';

class HomePage extends StatelessWidget {
  final UserService userService;

  HomePage({required this.userService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Cards'),
      ),
      body: UserCard(userService: userService),
    );
  }
}

void main() {
  final UserService _userService = UserService();

  runApp(MaterialApp(
    title: 'Login Demo',
    theme: ThemeData(
      primarySwatch: Colors.blue,
    ),
    initialRoute: '/home',
    routes: {
      '/login': (context) => LoginPage(),
      '/fail': (context) => FailPage(),
      '/home': (context) => HomePage(userService: _userService), 
    },
  ));
}
