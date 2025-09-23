import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("আমার প্রোফাইল"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            // 👇 Replace icon with your own image
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/images/girl.jpg"),
              // If you want online image:
              // backgroundImage: NetworkImage("https://example.com/myphoto.jpg"),
            ),
            SizedBox(height: 20),
            Text("নাম: সায়মা আলম চৌধুরী", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("ইমেইল: promisaimaalam@gmail.com", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("মোবাইল নম্বর: +৮৮০১XXXXXXXXX", style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
