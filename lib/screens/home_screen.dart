import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'profile_screen.dart';
import '../pages/signup_page.dart';
import '../pages/login_page.dart';
import '../pages/settings_page.dart';
import '../pages/about_page.dart';

class HomeScreen extends StatefulWidget {
  final Function(bool)? toggleTheme;
  final bool? isDarkMode;

  const HomeScreen({super.key, this.toggleTheme, this.isDarkMode});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List stages = [];
  int selectedIndex = 0;

  // Stage icons (field of the class)
  static const List<IconData> stageIcons = <IconData>[
    Icons.spa,                 // 🌱 বীজ ও অঙ্কুরোদগম
    Icons.grass,               // 🌿 চারা  (যদি না থাকে → Icons.park বা Icons.yard ব্যবহার করুন)
    Icons.eco,                 // 🍃 উদ্ভিদ বৃদ্ধি
    Icons.local_florist,       // 🌸 ফুল ধরা
    Icons.local_grocery_store, // 🛒 ফল ধরা ও সংগ্রহ (custom tomato icon দিলে আরও ভালো হবে)
  ];

  Future<void> loadData() async {
    final String response =
    await rootBundle.loadString('lib/data/problems.json');
    final data = await json.decode(response);
    setState(() {
      stages = data['stages'];
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DrawerHeader(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey,
                  // 👇 replaced Icon with Image
                  backgroundImage: AssetImage("assets/images/girl.jpg"),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('হোম'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('সেটিংস'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SettingsPage(
                        isDarkMode: widget.isDarkMode,
                        toggleTheme: widget.toggleTheme,
                      ),
                    ),
                  );
                },
              ),

              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('সম্পর্কে'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AboutPage()),
                  );
                },
              ),
              // 👇 Added Signup button
              ListTile(
                leading: const Icon(Icons.app_registration),
                title: const Text('সাইনআপ'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignupPage()),
                  );
                },
              ),
              // 👇 Added Login button
              ListTile(
                leading: const Icon(Icons.login),
                title: const Text('লগইন'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
              ),
              const Spacer(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('লগআউট'),
                onTap: () {
                  Navigator.pop(context); // Close drawer
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
              ),

            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: const Text(
          "প্ল্যান্টকেয়ার",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ProfileScreen()),
                );
              },
              child: const CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.logout, color: Colors.black),
          ),
        ],
      ),
      body: stages.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          const Center(
            child: Text(
              "বৃদ্ধির পর্যায়গুলির সংক্ষিপ্ত বিবরণ",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
          ),
          const Center(
            child: Text(
              "আপনার টমেটো গাছের সম্পূর্ণ জীবনচক্র অন্বেষণ করুন",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: List.generate(stages.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        Icon(
                          stageIcons[index],
                          size: 40,
                          color: selectedIndex == index
                              ? Colors.green
                              : Colors.grey,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          stages[index]['stage'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: selectedIndex == index
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: selectedIndex == index
                                ? Colors.green
                                : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: ListView.builder(
              itemCount: stages[selectedIndex]['problems'].length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, i) {
                var problem = stages[selectedIndex]['problems'][i];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.warning,
                                color: Colors.orange),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                problem['title'],
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.lightbulb_outline,
                                color: Colors.green),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                problem['solution'],
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _topNavItem(String title, int index, {bool isActive = false}) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        color: isActive ? Colors.black : Colors.grey,
      ),
    );
  }
}
