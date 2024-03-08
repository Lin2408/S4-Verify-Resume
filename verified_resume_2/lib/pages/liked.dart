// ignore_for_file: prefer_const_constructors, prefer_final_fields

import 'package:flutter/material.dart';
import 'package:verified_resume_2/pages/liked_resumes/liked_resumes.dart';

class likedPage extends StatelessWidget {
  const likedPage({super.key});

    //static List<Widget> _posts = <Widget> (this it what it should be after it is linked to actual widgets)
   static List _posts =[
    'post 1',
    'post 2',
    'post 3',
    'post 4',
    'post 5',
    'post 6',
    'post 7',
    'post 8',
    'post 9',
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Center(
          //   child: Container(
          //     height: 100,
          //     width: 200,
          //     color: Colors.black,
          //   ),
          // ),
          Expanded(
            child: ListView.builder(
              itemCount: _posts.length,
              itemBuilder: (context, index){
              return myResume(
                child: _posts[index],
              );
            }),
          ),
        ],
      ),
    );
  }
}