import 'package:flutter/material.dart';
import '../models/stage_model.dart';

class ProblemCard extends StatelessWidget {
  final Problem problem;
  ProblemCard({required this.problem});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(problem.title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("💡 সমাধান: ${problem.solution}",
                style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
