// user_data.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class User {
  final String name;
  final String email;
  final String password;

  User({
    required this.name,
    required this.email,
    required this.password,
  });

  // Convert User -> Map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'password': password,
    };
  }

  // Convert Map -> User
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'],
      email: map['email'],
      password: map['password'],
    );
  }
}

class UserPreferences {
  static const String _usersKey = "registered_users";

  // Save new user
  static Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final usersData = prefs.getStringList(_usersKey) ?? [];

    usersData.add(jsonEncode(user.toMap()));
    await prefs.setStringList(_usersKey, usersData);
  }

  // Get all users
  static Future<List<User>> getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersData = prefs.getStringList(_usersKey) ?? [];
    return usersData.map((e) => User.fromMap(jsonDecode(e))).toList();
  }
}
