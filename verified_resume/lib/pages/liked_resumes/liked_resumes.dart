// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class myResume extends StatelessWidget {
  final String child;

  myResume({required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Container(
          height: 180,
          color: Colors.deepPurple[200],
          child: Center(
            child: Text(
              child,
              style: TextStyle(fontSize: 25),
              )),
        ),
      ),
    );
  }
}