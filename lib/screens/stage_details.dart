import 'package:flutter/material.dart';
import '../models/stage_model.dart';
import '../widgets/problem_card.dart';

class StageDetails extends StatelessWidget {
  final Stage stage;
  StageDetails({required this.stage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(stage.stage)),
      body: ListView.builder(
        itemCount: stage.problems.length,
        itemBuilder: (context, index) {
          return ProblemCard(problem: stage.problems[index]);
        },
      ),
    );
  }
}
