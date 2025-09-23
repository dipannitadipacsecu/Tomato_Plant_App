// user_data.dart
class User {
  final String name;
  final String email;
  final String password;

  User({
    required this.name,
    required this.email,
    required this.password,
  });
}

// ✅ Global list for registered users
List<User> registeredUsers = [];
