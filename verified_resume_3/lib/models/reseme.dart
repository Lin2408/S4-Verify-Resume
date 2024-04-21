class UserResume {
  final String gender;
  final String education;
  final String goal;
  final String skills;
  final String workexperience;
  final String status;
  final String name;

  UserResume({
    required this.gender,
    required this.education,
    required this.goal,
    required this.skills,
    required this.workexperience,
    required this.status,
    required this.name,
  });

  factory UserResume.fromFirestore(Map<String, dynamic> data) {
    return UserResume(
      gender: data['gender'] ?? 0,
      education: data['education'] ?? '',
      goal: data['goal'] ?? '',
      skills: data['skills'] ?? '',
      workexperience: data["workexperience"] ??'',
      status: data["status"] ??'',
      name: data["name"] ??'',
    );
  }
}
