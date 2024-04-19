import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:verified_resume_2/components/my_drawer.dart';
import 'package:verified_resume_2/components/my_list_tile.dart';
import 'package:verified_resume_2/database/firestore.dart';

class HomePage extends StatelessWidget {
   HomePage({super.key});

  //firestore acces
  final FirestoreDatabase database = FirestoreDatabase();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('H O M E'),
      ),
      drawer: const MyDrawer(),
      body:  Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            // display user resume data
            StreamBuilder(
              stream: database.getUserResumeStream(),
              builder: (context, snapshot) {
                // show loading circle
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                
                // Cast snapshot.data to QuerySnapshot and retrieve docs
                final resumeDatas = snapshot.data!.docs;

                
                // no data
        
                if (snapshot.data == null || resumeDatas.isEmpty) {
                    return const Center(
                      child: Text("No resume created."),
                    );
                  }
        
              // return list
              return Expanded(
                  child: ListView.builder(
                    itemCount: resumeDatas.length,
                    itemBuilder:(context, index) {
                      // get each individual resumeDatas
                      final resumeData = resumeDatas[index];
                  
                      // Extract resume data
                        String name = resumeData['Name'];
                        int age = resumeData['Age'];
                        String language = resumeData['Language'];
                        Timestamp timestamp = resumeData['TimeStamp'];
                  
                      // return as a list tile
                      return MyListTile(
                        title: name, 
                        subTitle: language, 
                        numberValue: age,);
                    },
                  ),
                );
              }
            )
        ],),
      ),
    );
  }
}