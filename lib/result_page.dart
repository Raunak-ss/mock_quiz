import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String category;
  final int score;
  final List<Map<String, Object>> questions;

  const ResultPage({
    super.key,
    required this.category,
    required this.score,
    required this.questions, required int total, required List<int> answers,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$category Result"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: questions.length,
          itemBuilder: (context, index) {
            final question = questions[index];
            final correctAnswerIndex = question["answer"] as int;
            final correctAnswer =
            (question["options"] as List<String>)[correctAnswerIndex];

            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Q${index + 1}. ${question["question"]}",
                      style:
                      const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "✅ Correct Answer: $correctAnswer",
                      style: const TextStyle(color: Colors.green),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
