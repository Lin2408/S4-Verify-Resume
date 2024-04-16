import 'package:flutter/material.dart';
import 'package:flutter_swipable/flutter_swipable.dart';
import 'package:verified_resume_2/pages/business/user_service.dart';
import 'package:verified_resume_2/pages/models/user.dart';

class UserCard extends StatefulWidget {
  final UserService userService;

  UserCard({required this.userService});

  @override
  _UserCardState createState() => _UserCardState();
}

class _UserCardState extends State<UserCard> {
  late List<User> users;
  late List<User> favoriteUsers;

  @override
  void initState() {
    super.initState();
    users = widget.userService.getAllUsers();
    favoriteUsers = widget.userService.getFavoriteUsers();
  }

  void addToFavorites(User user) {
    setState(() {
      favoriteUsers.add(user);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) {
        return Swipable(
          onSwipeRight: (finalPosition) {
            addToFavorites(users[index]);
          },
          child: Card(
            child: ListTile(
              title: Text(users[index].username),
              subtitle: Text(users[index].email),
            ),
          ),
        );
      },
    );
  }
}
