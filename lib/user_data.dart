class User {
  final String name;
  final String email;
  final String password;

  User({required this.name, required this.email, required this.password});
}

// In-memory list to store registered users
List<User> registeredUsers = [];
