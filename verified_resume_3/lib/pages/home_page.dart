import 'package:flutter/material.dart';
import 'package:verified_resume_2/components/my_drawer.dart';
import 'package:verified_resume_2/components/my_list_tile.dart';
import 'package:verified_resume_2/database/firestore.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // Firestore access
  final FirestoreDatabase database = FirestoreDatabase();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('H O M E'),
      ),
      drawer: const MyDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            // Display user resume data
            StreamBuilder(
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

                // Return list
                return Expanded(
                  child: ListView.builder(
                    itemCount: resumeDatas.length,
                    itemBuilder: (context, index) {
                      // Get each individual resume data
                      final resumeData = resumeDatas[index];

                      // Extract resume data
                      String gender = resumeData['gender'];
                      String skills = resumeData['skills'];
                      String goal = resumeData['goal'];
                      String workExperience = resumeData['workExperience'];
                      String education = resumeData['education'];
                      String name = resumeData['name'];

                      // Return as a list tile
                      return MyListTile(
                        title: name,
                        subTitle: 'Skills: $skills, Goal: $goal, Work Experience: $workExperience, education: $education, gender: $gender', 
                      );
                    },
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
