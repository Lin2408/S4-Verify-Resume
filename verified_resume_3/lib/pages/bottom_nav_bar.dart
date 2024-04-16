// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:verified_resume_2/pages/business/user_service.dart';
import 'package:verified_resume_2/pages/home.dart';
import 'package:verified_resume_2/pages/liked.dart';
import 'package:verified_resume_2/pages/settings.dart';


class bottomNavigationBar extends StatefulWidget {
  final UserService userService;
 const bottomNavigationBar({Key? key, required this.userService}) : super(key: key);

  @override
  State<bottomNavigationBar> createState() => _bottomNavigationBarState();
} 

class _bottomNavigationBarState extends State<bottomNavigationBar> {
  int selectedIndex = 0;

  late final UserService _userService = UserService();                                                                                                                    


  List<Widget> get _pages {
    return [
      HomePage(),  
      likedPage(),
      settingsPage(), 
      ];
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(239,239,239, 1),
      body: Center(
        child: _pages.elementAt(selectedIndex),
        ),
      bottomNavigationBar: Container(
        color: Color.fromRGBO(210,215,217,1),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: GNav(
            backgroundColor: Color.fromRGBO(210,215,217,1),
            color: Colors.black,
            activeColor: Colors.black,
            tabBackgroundColor: Color.fromRGBO(239,239,239, 1), 
            gap: 8,
            padding: EdgeInsets.all(16),
           
            tabs: [     
              GButton(
                iconActiveColor: Color.fromRGBO(73,81,238, 1),
                icon: Icons.home_outlined,
                text: 'Home',
                ),
              GButton(
                iconActiveColor: Color.fromRGBO(73,81,238, 1),
                icon: Icons.favorite_outline,
                text: "Liked",
                ),
              GButton(
                iconActiveColor: Color.fromRGBO(73,81,238, 1),
                icon: Icons.settings_outlined,
                text: "Settings",
                ), 
            ],
            selectedIndex: selectedIndex,
            onTabChange: (index) => setState((){ 
              selectedIndex = index;
              }),
           ),
         ),
       ),
   );
  }
}