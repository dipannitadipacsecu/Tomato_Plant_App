class Problem {
  final String title;
  final String solution;

  Problem({required this.title, required this.solution});

  factory Problem.fromJson(Map<String, dynamic> json) {
    return Problem(
      title: json['title'],
      solution: json['solution'],
    );
  }
}

class Stage {
  final String stage;
  final List<Problem> problems;

  Stage({required this.stage, required this.problems});

  factory Stage.fromJson(Map<String, dynamic> json) {
    var problemsJson = json['problems'] as List;
    List<Problem> problemsList =
        problemsJson.map((p) => Problem.fromJson(p)).toList();

    return Stage(stage: json['stage'], problems: problemsList);
  }
}
