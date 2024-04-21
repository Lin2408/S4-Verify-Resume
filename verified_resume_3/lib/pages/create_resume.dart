import 'package:flutter/material.dart';
import 'package:verified_resume_2/components/my_back_button.dart';
import 'package:verified_resume_2/components/my_post_button.dart';
import 'package:verified_resume_2/components/my_textfield.dart';
import 'package:verified_resume_2/database/firestore.dart';

class CreateResume extends StatelessWidget {
  CreateResume({Key? key});

  final FirestoreDatabase database = FirestoreDatabase();

  final TextEditingController skillsController = TextEditingController();
  final TextEditingController goalController = TextEditingController();
  final TextEditingController workExperienceController = TextEditingController();
  final TextEditingController educationController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  void resumeDataResume() {
    // Only post resume if all fields are filled
    if (skillsController.text.isNotEmpty ||
        goalController.text.isNotEmpty ||
        workExperienceController.text.isNotEmpty ||
        educationController.text.isNotEmpty ||
        statusController.text.isNotEmpty ||
        genderController.text.isNotEmpty ||
        nameController.text.isNotEmpty) {

      String skills = skillsController.text;
      String goal = goalController.text;
      String workExperience = workExperienceController.text; 
      String education = educationController.text;
      String status = statusController.text;
      String gender = genderController.text;
      String name = nameController.text;

      // Call addResume function from FirestoreDatabase
      database.addResume(
        skills,
        goal,
        workExperience,
        education,
        status,
        gender,
        name,
      );
    }
      // Clear controllers after posting
      skillsController.clear();
      goalController.clear();
      workExperienceController.clear();
      educationController.clear();
      statusController.clear();
      genderController.clear();
      nameController.clear();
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
                  hintText: "Full name",
                  obsecureText: false,
                  controller: nameController,
                ),
                const SizedBox(height: 20),

                MyTextField(
                  hintText: "personal goals",
                  obsecureText: false,
                  controller: goalController,
                ),
                const SizedBox(height: 20),

                MyTextField(
                  hintText: "Skills",
                  obsecureText: false,
                  controller: skillsController,
                ),
                const SizedBox(height: 20),
                MyTextField(
                  hintText: "Experience/Current Occupation",
                  obsecureText: false,
                  controller: workExperienceController,
                ),
                const SizedBox(height: 20),
                
                MyTextField(
                  hintText: "Education",
                  obsecureText: false,
                  controller: educationController,
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  value: null, // Initially none selected
                  decoration: const InputDecoration(
                    labelText: 'Gender',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (String? newValue) {
                    // Update state to reflect the selected gender
                    genderController.text = newValue!;
                  },
                  items: <String>['Male', 'Female', 'Other']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList()
                ),
              ],
            ),
          ),
            PostButton(
            onTap: resumeDataResume, 
          ),
        ],
      ),
    );
  }
}
