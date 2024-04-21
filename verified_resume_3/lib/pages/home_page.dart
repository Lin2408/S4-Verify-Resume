import 'package:flutter/material.dart';
import 'package:verified_resume_2/components/my_drawer.dart';
import 'package:verified_resume_2/components/my_list_tile.dart';
import 'package:verified_resume_2/database/firestore.dart';
import 'package:verified_resume_2/components/my_card.dart'; 
import 'package:verified_resume_2/business/user_service.dart';

class HomePage extends StatelessWidget {
   HomePage({Key? key});

  // Firestore access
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
            // Display user resume data using UserCard
            Expanded(
              child: StreamBuilder(
                stream: database.getUserResumeStream(),
                builder: (context, snapshot) {
                  // Show loading circle
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  // Cast snapshot.data to QuerySnapshot and retrieve docs
                  final resumeDatas = snapshot.data!.docs;

                  // No data
                  if (snapshot.data == null || resumeDatas.isEmpty) {
                    return const Center(
                      child: Text("No resume created."),
                    );
                  }

                  // Print the name of each resume while fetching
                  for (var resumeData in resumeDatas) {
                    String goal = resumeData['goal'];
                    print('Fetching resume: $goal');
                  }

                  // Return UserCard component
                  return UserCard();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}