import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:verified_resume_2/pages/login.dart';
import 'package:verified_resume_2/pages/business/user_service.dart';


// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => UserService()),
//         // Add more providers as needed
//       ],
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: LoginPage(),
//       ),
//     );
//   }
// }

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserService(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}
