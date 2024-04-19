import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {

  final String? userType;

  const MyDrawer({super.key, this.userType});

  //logout user
  void logout() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              //drawer header
              DrawerHeader(
                child: Icon(
                  Icons.favorite,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
              ),            
              // home tile
              Padding(
                padding: const EdgeInsets.only(left: 25, top: 25),
                child: ListTile(
                  leading: Icon(
                    Icons.home,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: const Text("H O M E"),
                  onTap: () {
                    // because you're already on correct page
                    Navigator.pop(context);

                    //navigate to home page
                    Navigator.pushNamed(context, 'home_page');
                  }
                ),
              ),
            
            
              // profile tile
              Padding(
                padding: const EdgeInsets.only(left: 25, top: 25),
                child: ListTile(
                  leading: Icon(
                    Icons.person,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: const Text("P R O F I L E"),
                  onTap: () {
                    // because you're already on correct page
                    Navigator.pop(context);

                    //navigate to profile page
                    Navigator.pushNamed(context, 'profile_page');
                  }
                ),
              ),
            
              // Create resume tile (for employees)
              if (userType == 'Employee')
                Padding(
                  padding: const EdgeInsets.only(left: 25, top: 25),
                  child: ListTile(
                    leading: Icon(
                      Icons.group,
                      color: Theme.of(context).colorScheme.inversePrimary,
                    ),
                    title: const Text("C R E A T E  R E S U M E"),
                    onTap: () {
                      // Because you're already on the correct page
                      Navigator.pop(context);
                      // Navigate to create resume page
                      Navigator.pushNamed(context, 'create_resume_page');
                    },
                  ),
                ),

              // Requests tile (for employers/HR)
              if (userType == 'Employer/HR')
                Padding(
                  padding: const EdgeInsets.only(left: 25, top: 25),
                  child: ListTile(
                    leading: Icon(
                      Icons.group,
                      color: Theme.of(context).colorScheme.inversePrimary,
                    ),
                    title: const Text("R E Q U E S T S"),
                    onTap: () {
                      // Because you're already on the correct page
                      Navigator.pop(context);
                      // Navigate to requests page
                      Navigator.pushNamed(context, 'requests_page');
                    },
                  ),
                ),

                // profile tile
                Padding(
                  padding: const EdgeInsets.only(left: 25, top: 25),
                  child: ListTile(
                    leading: Icon(
                      Icons.person,
                      color: Theme.of(context).colorScheme.inversePrimary,
                    ),
                    title: const Text("S E T T I N G S"),
                    onTap: () {
                      // because you're already on correct page
                      Navigator.pop(context);

                      //navigate to profile page
                      Navigator.pushNamed(context, 'profile_page');
                    }
                  ),
                )
          
            
            ],
          ),
              // logout tile
              Padding(
                padding: const EdgeInsets.only(left: 25, bottom: 25),
                child: ListTile(
                  leading: Icon(
                    Icons.logout,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                  title: const Text("L O G O U T"),
                  onTap: logout,
                ),
              ),
        ],
      ),
    );
  }
}
