// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables


import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:verified_resume_2/pages/business/user_service.dart';
import 'package:verified_resume_2/pages/home.dart';
import 'package:verified_resume_2/pages/liked.dart';
import 'package:verified_resume_2/pages/settings.dart';


class bottomNavigationBar extends StatefulWidget {
  const bottomNavigationBar({super.key});

  @override
  State<bottomNavigationBar> createState() => _bottomNavigationBarState();
} 

class _bottomNavigationBarState extends State<bottomNavigationBar> {
  int selectedIndex = 0;

  late final UserService _userService = UserService();                                                                                                                    


  List<Widget> get _pages {
    return [
      HomePage(userService: _userService),  
      likedPage(),
      settingsPage(), 
      ];
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _pages.elementAt(selectedIndex),
        ),
      bottomNavigationBar: Container(
        color: Colors.grey.shade100,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: GNav(
            backgroundColor: Colors.grey.shade100,
            color: Colors.black,
            activeColor: Colors.black,
            tabBackgroundColor: Colors.grey.shade300,
            gap: 8,
            padding: EdgeInsets.all(16),
           
            tabs: [     
              GButton(
                icon: Icons.home_outlined,
                text: 'Home',
                ),
              GButton(
                icon: Icons.favorite_outline,
                text: "Liked",
                ),
              GButton(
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