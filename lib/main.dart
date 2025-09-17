import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TomatoApp());
}

class TomatoApp extends StatelessWidget {
  const TomatoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "টমেটো গাইড",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'NotoSansBengali', // বাংলা ফন্ট চাইলে assets এ যোগ করতে হবে
      ),
      home: const HomeScreen(),
    );
  }
}
