import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:verified_resume_2/components/my_back_button.dart';
import 'package:verified_resume_2/components/my_button.dart';
import 'package:verified_resume_2/components/my_list_tile.dart';
import 'package:verified_resume_2/database/firestore.dart';
import 'package:verified_resume_2/pages/create_resume.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

//firestore access
final FirestoreDatabase database = FirestoreDatabase();

class _ProfilePageState extends State<ProfilePage> {
  // current logged in user
  User? currentUser = FirebaseAuth.instance.currentUser;

  // future to fetch user details
  Future<DocumentSnapshot<Map<String, dynamic>>> getUserDetails() async {
    return await FirebaseFirestore.instance
        .collection("Users")
        .doc(currentUser!.email)
        .get();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        future: getUserDetails(),
        builder: (context, snapshot) {
          // loading..
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          // error
          else if (snapshot.hasError) {
            return Text("Error: ${snapshot.error}");
          }
          // data received
          else if (snapshot.hasData) {
            // extract data
            Map<String, dynamic>? user = snapshot.data!.data();

            return Center(
              child: Column(
                children: [
                  // back button
                  const Padding(
                    padding: EdgeInsets.only(
                      top: 50.0,
                      left: 25,
                    ),
                    child: Row(
                      children: [
                        MyBackButton(),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  //profile pic
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    padding: const EdgeInsets.all(25),
                    child: const Icon(
                      Icons.person,
                      size: 64,
                    ),
                  ),

                  const SizedBox(height: 25),
                  //username
                  Text(
                    user!['username'],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // email
                  Text(
                    user['email'],
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // display user resume data
                  StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection('UserResumes')
                        .doc(currentUser!.email) // Query the document with the ID as the user's email
                        .snapshots(),
                    builder: (context, snapshot) {
                      // show loading circle
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      // Handle error
                      if (snapshot.hasError) {
                        return Text("Error: ${snapshot.error}");
                      }

                      // Check if the document exists
                      if (!snapshot.hasData || !snapshot.data!.exists) {
                        return Column(
                          children: [
                            const Text("No resume created."),
                            Padding(
                              padding: const EdgeInsets.all(40.0),
                              child: MyButton(
                                text: "Create resume",
                                onTap: () {
                                  // Navigate to the new page when MyButton is tapped
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => CreateResume()),
                                  );
                                },
                              ),
                            )
                          ],
                        );
                      }

                      // Extract resume data from the document
                      final resumeData = snapshot.data!.data() as Map<String, dynamic>;

                      // Display the resume data for the current user
                      return Padding(
                        padding: const EdgeInsets.all(25),
                        child: MyListTile(
                          title: resumeData['gender'],
                          subTitle: resumeData['goal'],
                        ),
                      );
                    },
                  )
                ],
              ),
            );
          } else {
            return const Text("No data");
          }
        },
      ),
    );
  }
}


  // Future<void> fetchResumesFromFirestore() async {
  //   try {
  //     final querySnapshot = await resumesCollection.get();
  //     resumes = querySnapshot.docs
  //         .map((doc) => UserResume.fromFirestore(doc.data() as Map<String, dynamic>)) // Explicit cast to Map<String, dynamic>
  //         .toList();
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error fetching resumes: $e');
  //   }
  // }