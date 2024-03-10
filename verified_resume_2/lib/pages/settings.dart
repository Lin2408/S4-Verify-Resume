// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:verified_resume_2/main.dart';

class settingsPage extends StatelessWidget {
  const settingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(239,239,239, 1),
      body: Center(
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 90, vertical: 50),
              width: 256,
              height: 256,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromRGBO(239,239,239, 1),
              ),
              child: Center(
                child: Icon(Icons.settings_outlined, size: 90, color: Color.fromRGBO(73,81,238, 1),),
              

              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 30),
              padding: const EdgeInsets.symmetric(horizontal: 90),
              child: ElevatedButton(
                onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const myApp())
                );
                },
                
                child: Text("log out", selectionColor: Colors.black,
                )),
            ),
          ],
        ),
      ),
    );
  }
}