import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:verified_resume_2/models/reseme.dart';

class UserService extends ChangeNotifier {
  final CollectionReference resumesCollection =
      FirebaseFirestore.instance.collection('UserResumes');

  List<UserResume> resumes = [];
  List<UserResume> _favoriteResumes = [];

  Future<void> fetchResumesFromFirestore() async {
    try {
      final querySnapshot = await resumesCollection.get();
      resumes = querySnapshot.docs
          .map((doc) => UserResume.fromFirestore(doc.data() as Map<String, dynamic>)) // Explicit cast to Map<String, dynamic>
          .toList();
      notifyListeners();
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
    notifyListeners(); // Notify listeners about the state change
  }

  void removeFromFavorites(UserResume resume) {
    _favoriteResumes.remove(resume);
    notifyListeners();
  }
}