import 'package:verified_resume/models/user.dart';

class UserService {
  List<User> users = [];

  UserService() {
    users.add(User(username: 'user1', email: 'user1@example.com', password: 'aaa'));
    users.add(User(username: 'user2', email: 'user2@example.com', password: 'aaa'));
  }

  List<User> getAllUsers() {
    return List<User>.from(users); 
  }
}