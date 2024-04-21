class User {
  final String email;
  final String userType;
  final String username;

  User({
    required this.email,
    required this.userType,
    required this.username,
  });

  factory User.fromFirestore(Map<String, dynamic> data) {
    return User(
      email: data['email'] ?? '',
      userType: data['userType'] ?? '',
      username: data['username'] ?? '',
    );
  }
}
