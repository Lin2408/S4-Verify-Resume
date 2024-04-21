import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:verified_resume_2/components/my_button.dart';
import 'package:verified_resume_2/components/my_textfield.dart';
import 'package:verified_resume_2/helper/helper_function.dart';

class RegisterPage extends StatefulWidget {

  final void Function()? onTap;

  const RegisterPage({
    super.key, 
    required this.onTap
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // text controllers 
  final TextEditingController usernameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPasswordController = TextEditingController();

 // Variable to hold the selected user type
  String? selectedUserType;

  //register
  void registerUser () async {
    //show loading circle
    showDialog(
      context: context, 
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    //mak sure passwords match
    if (passwordController.text != confirmPasswordController.text) {
      //pop loading circle
      Navigator.pop(context);
      // show error message to user
      displayMessageToUser("Passwords don't match!", context);
    }

    // if passwords do match
    else{
      //try creating the user
        try {
          // create the user
          UserCredential? userCredential = 
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: emailController.text, 
            password: passwordController.text
          );

          // create a user document and add to firestore
          createUserDocument(userCredential);

          // pop loading circle
          if (context.mounted) Navigator.pop(context);

        } on FirebaseAuthException catch (e) {
          // pop loading circle'
          Navigator.pop(context);

          // display error message to user
          displayMessageToUser(e.code, context);
        }
    }
  }

  Future<void> createUserDocument(UserCredential? userCredential) async {
    if (userCredential != null && userCredential.user != null) {
      await FirebaseFirestore.instance
        .collection("Users")
        .doc(userCredential.user!.email)
        .set({
          'email': userCredential.user!.email,
          'username': usernameController.text,
          'usertype': selectedUserType,
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            // logo
            Icon(
              Icons.person,
              size: 80,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          
            const SizedBox(height: 25,),
          
            // app name
            const Text(
              'M I N I M A L',
              style: TextStyle(fontSize: 20),
            ),
          
            const SizedBox(height: 50,),
            
            // username
            MyTextField(
              hintText: "Username", 
              obsecureText: false, 
              controller: usernameController,
            ),
          
            const SizedBox(height: 10,),

            // email
            MyTextField(
              hintText: "Email", 
              obsecureText: false, 
              controller: emailController,
            ),
          
            const SizedBox(height: 10,),

            // password
            MyTextField(
              hintText: "Password", 
              obsecureText: true, 
              controller: passwordController,
            ),

            const SizedBox(height: 10,),

            // confirm password
            MyTextField(
              hintText: "Confirm Password", 
              obsecureText: true, 
              controller: confirmPasswordController,
            ),

            const SizedBox(height: 10,),

            // forgot password
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("Forgot Password?",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                  )
                ),
              ],
            ),

            const SizedBox(height: 25,),

             // User type dropdown
              DropdownButtonFormField<String>(
                value: selectedUserType,
                hint: const Text('Select User Type'),
                onChanged: (value) {
                  setState(() {
                    selectedUserType = value;
                  });
                },
                items: const [
                  DropdownMenuItem(
                    value: 'employee',
                    child: Text('Employee'),
                  ),
                  DropdownMenuItem(
                    value: 'employer/hr',
                    child: Text('Employer/HR'),
                  ),
                ],
              ),

            const SizedBox(height: 25,),
            
            // register button
            MyButton(
              text: "Register", 
              onTap: registerUser,
              ),

            const SizedBox(height: 25,),

            // sign up
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.inversePrimary
                  ),
                ),
                GestureDetector(
                  onTap: widget.onTap,
                  child: const Text(
                    " Login Here",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            )
            ],
          
          ),
        )
      ),
    );
  }
}