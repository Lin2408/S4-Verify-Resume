import 'package:flutter/material.dart';
import 'package:verified_resume_2/pages/business/user_service.dart';
import 'package:verified_resume_2/pages/liked_resumes/cards.dart';


class homePage extends StatelessWidget {
  final UserService userService;

  homePage({required this.userService});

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