
import 'package:verified_resume_2/pages/models/user.dart';

class UserService {
  List<User> users = [];
  List<User> _favoriteUsers = [];

  UserService() {
    users.add(User(username: 'user1', email: 'user1@example.com', password: 'aaa'));
    users.add(User(username: 'user2', email: 'user2@example.com', password: 'aaa'));
    users.add(User(username: 'user3', email: 'user3@example.com', password: 'aaa'));
    users.add(User(username: 'user4', email: 'user4@example.com', password: 'aaa'));
    users.add(User(username: 'user5', email: 'user5@example.com', password: 'aaa'));
    users.add(User(username: 'user6', email: 'user6@example.com', password: 'aaa'));
  }

  List<User> getAllUsers() {
    return List<User>.from(users); 
  }
    List<User> getFavoriteUsers() {
    return List<User>.from(_favoriteUsers);
  }

  void addToFavorites(User user) {
    _favoriteUsers.add(user);
  }
}