import 'package:flutter/material.dart';
import 'package:flutter_swipable/flutter_swipable.dart';
import 'package:verified_resume_2/pages/business/user_service.dart';
import 'package:verified_resume_2/pages/models/user.dart';

class HomePage extends StatefulWidget {
  final UserService userService;
  
  HomePage({required this.userService});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
    return Scaffold(
      appBar: AppBar(
        title: Text('User Cards'),
      ),
      body: ListView.builder(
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
      ),
    );
  }
}
