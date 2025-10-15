// Home_page.dart
import 'package:flutter/material.dart';
import 'quiz_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {"title": "Science", "icon": Icons.science},
      {"title": "History", "icon": Icons.account_balance},
      {"title": "Technology", "icon": Icons.laptop},
      {"title": "Sports", "icon": Icons.sports_soccer},
      {"title": "Geography", "icon": Icons.public},
      {"title": "Movies", "icon": Icons.movie},
    ];

    final recentScores = [
      {"category": "Sports", "date": "1/10/2025", "score": 2},
      {"category": "Science", "date": "1/09/2025", "score": 4},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("QuizWhiz"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Choose a Category",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                itemCount: categories.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              QuizPage(category: categories[index]["title"] as String),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 5,
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(categories[index]["icon"] as IconData,
                              size: 40, color: Colors.blue),
                          const SizedBox(height: 10),
                          Text(
                            categories[index]["title"] as String,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              const Text(
                "Recent Scores",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Column(
                children: recentScores.map((score) {
                  return ListTile(
                    leading: const Icon(Icons.history, color: Colors.blue),
                    title: Text(score["category"] as String),
                    subtitle: Text(score["date"] as String),
                    trailing: Text(
                      "${score["score"]} Points",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.blue),
                    ),
                  );
                }).toList(),
              )
            ],
          ),
        ),
      ),
    );
  }
}

