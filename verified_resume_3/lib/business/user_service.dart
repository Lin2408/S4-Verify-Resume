import 'package:flutter/material.dart';
import 'package:verified_resume_2/database/firestore.dart'; // Import the FirestoreDatabase class
import 'package:verified_resume_2/models/reseme.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserService extends ChangeNotifier {
  final FirestoreDatabase database = FirestoreDatabase(); // Initialize FirestoreDatabase

  List<UserResume> resumes = [];
  List<UserResume> _favoriteResumes = [];

  // Fetch resumes from Firestore using FirestoreDatabase
// Fetch resumes from Firestore using FirestoreDatabase
// Fetch resumes from Firestore using FirestoreDatabase
// Fetch resumes from Firestore using FirestoreDatabase
Future<void> fetchResumesFromFirestore() async {
  try {
    final Stream<QuerySnapshot> userResumeStream = database.getUserResumeStream();
    await for (QuerySnapshot snapshot in userResumeStream) {
      // Your existing code to process the snapshot
      print('Fetched ${snapshot.docs.length} documents from Firestore');
      
      for (QueryDocumentSnapshot doc in snapshot.docs) {
        // Print the entire document data
        print('Document data: ${doc.data()}');
        
        // Extract resume data
        String gender = doc['gender'];
        String skills = doc['skills'];
        String goal = doc['goal'];
        String workExperience = doc['workExperience'];
        String education = doc['education'];
        String name = doc['name'];
        String status = doc['status'];
        
        // Create a UserResume object
        UserResume resume = UserResume(
          gender: gender,
          workexperience: workExperience,
          name: name,
          education: education,
          goal: goal,
          skills: skills,
          status: status,
        );
        print('goal: $goal ');
        // Print the created UserResume object
        print('Resume: $resume');
      }
      
      // Update the resumes list
      resumes = snapshot.docs
          .map((doc) => UserResume.fromFirestore(doc.data() as Map<String, dynamic>))
          .toList();
      
      // Print the entire resumes list
      print('All Resumes: $resumes');
      
      // Notify listeners
      notifyListeners();
    }
  } catch (e) {
    print('Error fetching resumes: $e');
  }
}




  List<UserResume> getAllResumes() {
    print('All Resumes: $resumes');
    return List<UserResume>.from(resumes);
  }

  List<UserResume> getFavoriteResumes() {
    return List<UserResume>.from(_favoriteResumes);
  }

  void addToFavorites(UserResume resume) {
    _favoriteResumes.add(resume);
    notifyListeners();
  }

  void removeFromFavorites(UserResume resume) {
    _favoriteResumes.remove(resume);
    notifyListeners();
  }
}
