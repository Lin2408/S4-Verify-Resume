import 'package:bottom_nav_test/pages/Nav.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const myApp());
}

class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: bottomNavigationBar(),
    );
  }
}
