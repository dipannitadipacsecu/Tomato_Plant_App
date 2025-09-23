import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('সম্পর্কে')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'টমেটো গাছের পরিচর্যা অ্যাপ',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'সংস্করণ: ১.০.০',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'এই অ্যাপটি আপনাকে আপনার টমেটো গাছগুলির দেখভাল করতে এবং তাদের ট্র্যাক করতে সাহায্য করে। আপনি গাছের বৃদ্ধির পর্যায়গুলি পর্যবেক্ষণ করতে, সমস্যাগুলি চিহ্নিত করতে এবং সমাধান পেতে পারেন।',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'ফ্লাটার ব্যবহার করে ❤️ দিয়ে তৈরি করা হয়েছে।',
              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
