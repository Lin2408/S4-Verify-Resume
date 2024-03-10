import 'package:flutter/material.dart';
import 'package:verified_resume_2/pages/business/user_service.dart';
import 'package:verified_resume_2/pages/models/user.dart';
import 'package:swipe_cards/draggable_card.dart';
import 'package:swipe_cards/swipe_cards.dart';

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
      backgroundColor: Color.fromRGBO(239,239,239, 1),
      body: Center(
        child: Container(
          margin: EdgeInsets.only(top: 30),
          width: MediaQuery.of(context).size.width * 0.8,
          height: MediaQuery.of(context).size.height * 0.75,
          child: SwipeCards(
            matchEngine: MatchEngine(
                swipeItems: users.map((user) {
              return SwipeItem(
                content: user,
                likeAction: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text("Liked ${user.username}"),
                    duration: Duration(milliseconds: 500),
                  ));
                },
                nopeAction: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text("Nope ${user.username}"),
                    duration: Duration(milliseconds: 500),
                  ));
                },
                superlikeAction: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text("Superliked ${user.username}"),
                    duration: Duration(milliseconds: 500),
                  ));
                },
                onSlideUpdate: (SlideRegion? region) async {
                  print("Region $region");
                },
              );
            }).toList()),
            itemBuilder: (BuildContext context, int index) {
              User user = users[index];
              return Card(
                color: Color.fromRGBO(131,163,243, 1),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Username: ${user.username}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text('Email: ${user.email}'),
                      SizedBox(height: 5),
                      Text('Skills: ${user.skills}'),
                      SizedBox(height: 5),
                      Text('Work Experience: ${user.workExperience}'),
                      SizedBox(height: 5),
                      Text('Education: ${user.education}'),
                    ],
                  ),
                ),
              );
            },
            onStackFinished: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text("Stack Finished"),
                duration: Duration(milliseconds: 500),
              ));
            },
            itemChanged: (SwipeItem item, int index) {
              print("item: ${item.content.username}, index: $index");
            },
            leftSwipeAllowed: true,
            rightSwipeAllowed: true,
            upSwipeAllowed: true,
            fillSpace: true,
            likeTag: Container(
              margin: const EdgeInsets.all(15.0),
              padding: const EdgeInsets.all(3.0),
              decoration:
                  BoxDecoration(border: Border.all(color: Colors.green)),
              child: Text('Like'),
            ),
            nopeTag: Container(
              margin: const EdgeInsets.all(15.0),
              padding: const EdgeInsets.all(3.0),
              decoration: BoxDecoration(border: Border.all(color: Colors.red)),
              child: Text('Nope'),
            ),
            superLikeTag: Container(
              margin: const EdgeInsets.all(15.0),
              padding: const EdgeInsets.all(3.0),
              decoration:
                  BoxDecoration(border: Border.all(color: Colors.orange)),
              child: Text('Super Like'),
            ),
          ),
        ),
      ),
    );
  }
}
