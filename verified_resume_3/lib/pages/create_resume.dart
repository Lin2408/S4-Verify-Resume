import 'package:flutter/material.dart';
import 'package:verified_resume_2/components/my_back_button.dart';
import 'package:verified_resume_2/components/my_post_button.dart';
import 'package:verified_resume_2/components/my_textfield.dart';
import 'package:verified_resume_2/database/firestore.dart';

class CreateResume extends StatelessWidget {
  CreateResume({Key? key});

  final FirestoreDatabase database = FirestoreDatabase();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController languageController = TextEditingController();
  final TextEditingController skillController = TextEditingController();
  final TextEditingController introductionController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController degreeController = TextEditingController();

  void resumeDataResume() {
    if (nameController.text.isNotEmpty &&
        ageController.text.isNotEmpty &&
        languageController.text.isNotEmpty &&
        skillController.text.isNotEmpty &&
        introductionController.text.isNotEmpty &&
        experienceController.text.isNotEmpty &&
        degreeController.text.isNotEmpty
        ) {
      String name = nameController.text;
      int age = int.parse(ageController.text);
      String language = languageController.text;
      String skill = skillController.text;
      String intro = introductionController.text;
      String experience = experienceController.text;
      String degree = degreeController.text;
      database.addResume(
        name,
        age.toString(),
        language,
        skill,
        intro,
        experience,
        degree,
      );
    }

    // Clear controllers
    nameController.clear();
    ageController.clear();
    languageController.clear();
    skillController.clear();
    introductionController.clear();
    experienceController.clear();
    degreeController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 50.0, left: 25.0),
            child: Row(
              children: [
                MyBackButton(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                MyTextField(
                  hintText: "Full Name",
                  obsecureText: false,
                  controller: nameController,
                ),
                const SizedBox(height: 20),
                // MyTextField(
                //   hintText: "Introduction",
                //   obsecureText: false,
                //   controller: introductionController,
                // ),
                // const SizedBox(height: 20),
                // MyTextField(
                //   hintText: "Age",
                //   obsecureText: false,
                //   controller: ageController,
                // ),
                // const SizedBox(height: 20),
                // MyTextField(
                //   hintText: "Skills",
                //   obsecureText: false,
                //   controller: skillController,
                // ),
                // const SizedBox(height: 20),
                // MyTextField(
                //   hintText: "Experience/ current occupation",
                //   obsecureText: false,
                //   controller: experienceController,
                // ),
                // const SizedBox(height: 20),
                // MyTextField(
                //   hintText: "Degrees",
                //   obsecureText: false,
                //   controller: degreeController,
                // ),
                const SizedBox(height: 20),
                PostButton(
                  onTap: resumeDataResume,
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
