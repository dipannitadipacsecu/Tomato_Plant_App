import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'pages/signup_page.dart';
import 'pages/login_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const TomatoApp());
}

class TomatoApp extends StatefulWidget {
  const TomatoApp({super.key});

  @override
  State<TomatoApp> createState() => _TomatoAppState();

  // 👇 This makes it easy to change theme from anywhere (like SettingsPage)
  static _TomatoAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_TomatoAppState>();
}

class _TomatoAppState extends State<TomatoApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "টমেটো গাইড",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'NotoSansBengali', // বাংলা ফন্ট চাইলে assets এ যোগ করতে হবে
      ),
      darkTheme: ThemeData.dark(), // 👈 Added dark theme
      themeMode: _themeMode,       // 👈 Controls light/dark
      home: const SignupPage(),    // 👈 No change, still starts with SignupPage
    );
  }
}
