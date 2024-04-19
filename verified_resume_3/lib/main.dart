import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:verified_resume_2/Auth/auth.dart';
import 'package:verified_resume_2/Auth/login_or_register.dart';
import 'package:verified_resume_2/firebase_options.dart';
import 'package:verified_resume_2/pages/create_resume.dart';
import 'package:verified_resume_2/pages/home_page.dart';
import 'package:verified_resume_2/pages/profile_page.dart';
import 'package:verified_resume_2/themes/dark_theme.dart';
import 'package:verified_resume_2/themes/light_theme.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AuthPage(),
      theme: lightMode,
      darkTheme: darkMode,
      routes: {
        'login_register_page':(context) => const LoginOrRegister(),
        'home_page':(context) =>  HomePage(),
        'profile_page': (context) =>  const ProfilePage(),
        'create_resume_page': (context) => CreateResume(),
      },
    );
  }
}