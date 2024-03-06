import 'package:flutter/material.dart';

class FailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Failed'),
      ),
      body: Center(
        child: Text(
          'Login Failed!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
