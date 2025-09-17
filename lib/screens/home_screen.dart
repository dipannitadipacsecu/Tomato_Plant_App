import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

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
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "প্ল্যান্টকেয়ার",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
          Padding(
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

                // Title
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

                // Stage Selector (icons + stage name)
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

                // Problem Cards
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
