
class User {
  final String username;
  final String email;
  final String password;
  final String skills;
  final String workExperience;
  final String education;

  User({required this.username, required this.email, required this.password, required this.skills, required this.workExperience, required this.education});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      username: json['username'],
      email: json['email'],
      password: json['password'],
      skills: json['skills'],
      workExperience: json['workExperience'],
      education: json['education'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'password': password,
      'skills': skills,
      'workExperience': workExperience,
      'education': education,
    };
  }
}