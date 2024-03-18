// // ignore_for_file: prefer_const_constructors, prefer_final_fields

// import 'package:flutter/material.dart';
// import 'package:swipe_cards/swipe_cards.dart';
// import 'package:verified_resume_2/pages/business/user_service.dart';
// import 'package:verified_resume_2/pages/liked_resumes/liked_resumes.dart';
// import 'package:verified_resume_2/pages/models/user.dart';

// class likedPage extends StatefulWidget {
//   const likedPage({super.key, required this.userService});
  
//    final UserService userService;

//   @override
//   State<likedPage> createState() => _likedPageState();
// }

// class _likedPageState extends State<likedPage> {
//   late List<User> users;
//   late List<User> favoriteUsers;

//   @override
//   void initState() {
//     super.initState();
//     users = widget.userService.getAllUsers();
//     favoriteUsers = widget.userService.getFavoriteUsers();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color.fromRGBO(239,239,239, 1),
//       body: ListView.builder(
//         itemCount: favoriteUsers.length,
//         itemBuilder: (context, index) {
//           User user = favoriteUsers[index];
//           return Card(
//             margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//             color: Color.fromRGBO(131,163,243, 1),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Username: ${user.username}',
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 5),
//                   Text('Email: ${user.email}'),
//                   SizedBox(height: 5),
//                   Text('Skills: ${user.skills}'),
//                   SizedBox(height: 5),
//                   Text('Work Experience: ${user.workExperience}'),
//                   SizedBox(height: 5),
//                   Text('Education: ${user.education}'),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:verified_resume_2/pages/business/user_service.dart';
// import 'package:verified_resume_2/pages/models/user.dart';

// class likedPage extends StatelessWidget {
//   const likedPage({Key? key}):super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     final userService = Provider.of<UserService>(context);
//     final favoriteUsers = userService.getFavoriteUsers();

//     return Scaffold(
//       appBar: AppBar(
//         title:const Text('Liked Users'),
//       ),
//       body: ListView.builder(
//         itemCount: favoriteUsers.length,
//         itemBuilder: (context, index) {
//           final user = favoriteUsers[index];
//           return ListTile(
//             title: Text(user.username),
//             subtitle: Text(user.email),
//             trailing: IconButton(
//               icon: Icon(Icons.favorite),
//               color: Colors.red,
//               onPressed: () {
//                 // Toggle favorite status
//                 userService.addToFavorites(user);
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:verified_resume_2/pages/business/user_service.dart';
import 'package:verified_resume_2/pages/models/user.dart';

class likedPage extends StatelessWidget {
  const likedPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userService = Provider.of<UserService>(context);
    final favoriteUsers = userService.getFavoriteUsers();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Liked Users'),
      ),
      body: ListView.builder(
        itemCount: favoriteUsers.length,
        itemBuilder: (context, index) {
          final user = favoriteUsers[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            color: Color.fromRGBO(131, 163, 243, 1),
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
                  SizedBox(height: 5),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: Icon(Icons.favorite),
                      color: Colors.red,
                      onPressed: () {
                        // Remove from favorites
                        userService.removeFromFavorites(user);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

