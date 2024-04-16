
import 'package:flutter/material.dart';
import 'package:verified_resume_2/pages/models/user.dart';
import 'package:flutter/foundation.dart';


class UserService extends ChangeNotifier{
  List<User> users = [];
  List<User> _favoriteUsers = [];

  UserService() {
users.add(User(
  username: 'abc',
  email: 'john.doe@example.com',
  password: 'abc',
  skills: 'Flutter, Dart, UI/UX Design',
  workExperience: 'Software Engineer at XYZ Corp',
  education: 'Bachelor of Science in Computer Science',
));

users.add(User(
  username: 'JaneSmith',
  email: 'jane.smith@example.com',
  password: 'qwerty123',
  skills: 'Java, Spring Boot, MySQL',
  workExperience: 'Full Stack Developer at ABC Inc.',
  education: 'Master of Computer Applications',
));

users.add(User(
  username: 'AliceJohnson',
  email: 'alice.johnson@example.com',
  password: 'pass1234',
  skills: 'Python, Django, MongoDB',
  workExperience: 'Data Scientist at PQR Tech',
  education: 'Bachelor of Technology in Information Technology',
));

users.add(User(
  username: 'BobRoss',
  email: 'bob.ross@example.com',
  password: 'happytrees',
  skills: 'Oil Painting, Landscape Art, Instruction',
  workExperience: 'Art Instructor at Joyful Studios',
  education: 'Bachelor of Fine Arts in Painting',
));

users.add(User(
  username: 'EmilyWang',
  email: 'emily.wang@example.com',
  password: 'p@ssw0rd',
  skills: 'JavaScript, React, Node.js',
  workExperience: 'Frontend Developer at XYZ Corp',
  education: 'Bachelor of Science in Computer Engineering',
));

users.add(User(
  username: 'MichaelChang',
  email: 'michael.chang@example.com',
  password: 'chang123',
  skills: 'C++, Data Structures, Algorithms',
  workExperience: 'Software Engineer at ABC Software Solutions',
  education: 'Master of Science in Computer Science',
));

  }

  List<User> getAllUsers() {
    return List<User>.from(users);
  }

  List<User> getFavoriteUsers() {
    return List<User>.from(_favoriteUsers);
  }

  void addToFavorites(User user) {
    _favoriteUsers.add(user);
    notifyListeners(); // Notify listeners about the state change
  }

    void removeFromFavorites(User user) {
    _favoriteUsers.remove(user);
    notifyListeners(); 
  }
  
}