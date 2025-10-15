import 'package:flutter/material.dart';
import 'result_page.dart';

class QuizPage extends StatefulWidget {
  final String category;
  const QuizPage({super.key, required this.category});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentIndex = 0;
  int score = 0;
  List<int> selectedAnswers = [];

  // har subject ke liye 20-20 question  diye gaye h
  final Map<String, List<Map<String, Object>>> allQuestions = {
    "Science": [
      {
        "question": "What is the chemical symbol for water?",
        "options": ["H2O", "O2", "CO2", "NaCl"],
        "answer": 0,
      },
      {
        "question": "Which gas do plants absorb during photosynthesis?",
        "options": ["Oxygen", "Carbon Dioxide", "Nitrogen", "Hydrogen"],
        "answer": 1,
      },
      {
        "question": "What is the speed of light?",
        "options": ["3×10^8 m/s", "1×10^6 m/s", "3×10^6 m/s", "1×10^8 m/s"],
        "answer": 0,
      },
      {
        "question": "Which part of the cell contains genetic material?",
        "options": ["Cytoplasm", "Nucleus", "Mitochondria", "Ribosome"],
        "answer": 1,
      },
      {
        "question": "What planet is known as the Morning Star?",
        "options": ["Venus", "Mars", "Jupiter", "Saturn"],
        "answer": 0,
      },
      {
        "question": "What is the powerhouse of the cell?",
        "options": ["Nucleus", "Ribosome", "Mitochondria", "Chloroplast"],
        "answer": 2,
      },
      {
        "question": "Which vitamin is produced when skin is exposed to sunlight?",
        "options": ["Vitamin A", "Vitamin B", "Vitamin C", "Vitamin D"],
        "answer": 3,
      },
      {
        "question": "Which is the heaviest naturally occurring element?",
        "options": ["Uranium", "Plutonium", "Osmium", "Lead"],
        "answer": 0,
      },
      {
        "question": "What is the center of an atom called?",
        "options": ["Electron", "Proton", "Neutron", "Nucleus"],
        "answer": 3,
      },
      {
        "question": "Which organ purifies blood in the human body?",
        "options": ["Heart", "Kidney", "Liver", "Lungs"],
        "answer": 1,
      },
      {
        "question": "Which blood group is known as universal donor?",
        "options": ["A", "B", "AB", "O negative"],
        "answer": 3,
      },
      {
        "question": "What is Newton’s third law?",
        "options": [
          "F = ma",
          "Every action has equal and opposite reaction",
          "Energy is conserved",
          "What goes up must come down"
        ],
        "answer": 1,
      },
      {
        "question": "Which is the largest organ in human body?",
        "options": ["Heart", "Liver", "Skin", "Brain"],
        "answer": 2,
      },
      {
        "question": "What is the boiling point of water?",
        "options": ["90°C", "95°C", "100°C", "110°C"],
        "answer": 2,
      },
      {
        "question": "DNA stands for?",
        "options": [
          "Deoxyribonucleic Acid",
          "Deoxyribose Neutral Acid",
          "Double Nucleic Acid",
          "Dynamic Nucleic Acid"
        ],
        "answer": 0,
      },
      {
        "question": "Which gas is essential for respiration?",
        "options": ["Carbon dioxide", "Oxygen", "Nitrogen", "Helium"],
        "answer": 1,
      },
      {
        "question": "What planet is closest to the Sun?",
        "options": ["Venus", "Earth", "Mercury", "Mars"],
        "answer": 2,
      },
      {
        "question": "How many bones are in adult human body?",
        "options": ["206", "208", "210", "212"],
        "answer": 0,
      },
      {
        "question": "What is the SI unit of Force?",
        "options": ["Joule", "Newton", "Pascal", "Watt"],
        "answer": 1,
      },
      {
        "question": "What is the hardest natural substance?",
        "options": ["Iron", "Gold", "Diamond", "Platinum"],
        "answer": 2,
      },
    ],

    "History": [
      {
        "question": "Who was the first President of the USA?",
        "options": ["Abraham Lincoln", "George Washington", "Thomas Jefferson", "John Adams"],
        "answer": 1,
      },
      {
        "question": "In which year did World War II end?",
        "options": ["1940", "1945", "1950", "1939"],
        "answer": 1,
      },
      {
        "question": "Who discovered America?",
        "options": ["Christopher Columbus", "Vasco da Gama", "Magellan", "Marco Polo"],
        "answer": 0,
      },
      {
        "question": "Who was the founder of the Mughal Empire in India?",
        "options": ["Akbar", "Babur", "Aurangzeb", "Humayun"],
        "answer": 1,
      },
      {
        "question": "Which country built the Great Wall?",
        "options": ["India", "China", "Japan", "Egypt"],
        "answer": 1,
      },
      {
        "question": "Who was known as Iron Man of India?",
        "options": ["Gandhi", "Sardar Patel", "Bose", "Nehru"],
        "answer": 1,
      },
      {
        "question": "Who was the first woman Prime Minister of India?",
        "options": ["Indira Gandhi", "Sarojini Naidu", "Pratibha Patil", "Sushma Swaraj"],
        "answer": 0,
      },
      {
        "question": "When did India get Independence?",
        "options": ["1945", "1947", "1950", "1952"],
        "answer": 1,
      },




    ],
    "Technology": [

      {
        "question": "Who was the first President of the United States?",
        "options": ["Abraham Lincoln", "George Washington", "Thomas Jefferson", "John Adams"],
        "answer": 1,
      },

      {
        "question": "Who was the first President of the USA?",
        "options": ["Abraham Lincoln", "George Washington", "Thomas Jefferson", "John Adams"],
        "answer": 1,
      },
      {
        "question": "In which year did World War II end?",
        "options": ["1940", "1945", "1950", "1939"],
        "answer": 1,
      },
      {
        "question": "Who discovered America?",
        "options": ["Christopher Columbus", "Vasco da Gama", "Magellan", "Marco Polo"],
        "answer": 0,
      },
      {
        "question": "Who was the founder of the Mughal Empire in India?",
        "options": ["Akbar", "Babur", "Aurangzeb", "Humayun"],
        "answer": 1,
      },
      {
        "question": "Which country built the Great Wall?",
        "options": ["India", "China", "Japan", "Egypt"],
        "answer": 1,
      },
      {
        "question": "Who was known as Iron Man of India?",
        "options": ["Gandhi", "Sardar Patel", "Bose", "Nehru"],
        "answer": 1,
      },
      {
        "question": "Who was the first woman Prime Minister of India?",
        "options": ["Indira Gandhi", "Sarojini Naidu", "Pratibha Patil", "Sushma Swaraj"],
        "answer": 0,
      },
      {
        "question": "When did India get Independence?",
        "options": ["1945", "1947", "1950", "1952"],
        "answer": 1,
      },

    ],
    "Technology": [
      {
        "question": "Flutter is developed by which company?",
        "options": ["Apple", "Google", "Microsoft", "Facebook"],
        "answer": 1,
      },
      {
        "question": "Which programming language is used in Flutter?",
        "options": ["Java", "Kotlin", "Dart", "Swift"],
        "answer": 2,
      },
      {
        "question": "What is the command to create a new Flutter project?",
        "options": ["flutter init", "flutter create", "dart create", "flutter new"],
        "answer": 1,
      },
      {
        "question": "Which widget is the root of a Flutter app?",
        "options": ["Container", "Scaffold", "MaterialApp", "Column"],
        "answer": 2,
      },
      {
        "question": "What does 'hot reload' do in Flutter?",
        "options": [
          "Restarts app",
          "Updates UI without losing state",
          "Clears cache",
          "Rebuilds project"
        ],
        "answer": 1,
      },
      {
        "question": "Which widget is used for scrolling in Flutter?",
        "options": ["ListView", "Container", "Column", "Row"],
        "answer": 0,
      },
      {
        "question": "What is the default database used in Flutter local storage?",
        "options": ["SQLite", "Firebase", "Hive", "PostgreSQL"],
        "answer": 0,
      },
      {
        "question": "Which function is the entry point of a Flutter app?",
        "options": ["run()", "main()", "start()", "init()"],
        "answer": 1,
      },
      {
        "question": "Which widget is used to create infinite scrolling lists?",
        "options": ["GridView", "ListView.builder", "Stack", "Expanded"],
        "answer": 1,
      },
      {
        "question": "Which widget is used to display a snackbar?",
        "options": ["AppBar", "ScaffoldMessenger", "Dialog", "PopupMenu"],
        "answer": 1,
      },
      {
        "question": "Which state management technique is provided by Flutter SDK?",
        "options": ["Provider", "GetX", "Bloc", "setState()"],
        "answer": 3,
      },
      {
        "question": "Which widget is used for flexible layouts?",
        "options": ["Row", "Expanded", "Stack", "GridView"],
        "answer": 1,
      },
      {
        "question": "What is the extension of Flutter widget files?",
        "options": [".dart", ".flutter", ".java", ".xml"],
        "answer": 0,
      },
      {
        "question": "Which command is used to run a Flutter app?",
        "options": ["dart run", "flutter run", "flutter start", "flutter build"],
        "answer": 1,
      },
      {
        "question": "What is the use of pubspec.yaml file?",
        "options": [
          "Project entry point",
          "To store packages & dependencies",
          "Database storage",
          "User interface design"
        ],
        "answer": 1,
      },
      {
        "question": "Which widget is used to make a widget clickable?",
        "options": ["Column", "GestureDetector", "Container", "Expanded"],
        "answer": 1,
      },
      {
        "question": "Which widget helps in responsive design?",
        "options": ["MediaQuery", "Scaffold", "SizedBox", "AppBar"],
        "answer": 0,
      },
      {
        "question": "Flutter uses which rendering engine?",
        "options": ["Skia", "OpenGL", "Vulkan", "Metal"],
        "answer": 0,
      },
      {
        "question": "Which command is used to get all dependencies in Flutter?",
        "options": ["flutter install", "flutter pub get", "flutter packages", "flutter run"],
        "answer": 1,
      },
      {
        "question": "What is the latest stable Flutter version as of 2025?",
        "options": ["2.10", "3.0", "3.24", "4.0"],
        "answer": 2,
      },
    ],

    "Sports": [
      {
        "question": "How many players are there in a football (soccer) team on the field?",
        "options": ["9", "10", "11", "12"],
        "answer": 2,
      },
      {
        "question": "Which country won the first FIFA World Cup in 1930?",
        "options": ["Brazil", "Argentina", "Uruguay", "Germany"],
        "answer": 2,
      },
      {
        "question": "How many players are there in a cricket team?",
        "options": ["10", "11", "12", "15"],
        "answer": 1,
      },
      {
        "question": "Who has won the most Olympic gold medals?",
        "options": ["Usain Bolt", "Michael Phelps", "Carl Lewis", "Mark Spitz"],
        "answer": 1,
      },
      {
        "question": "Which sport is known as the ‘king of sports’?",
        "options": ["Cricket", "Football", "Tennis", "Basketball"],
        "answer": 1,
      },
      {
        "question": "Who is known as the God of Cricket?",
        "options": ["Virat Kohli", "Sachin Tendulkar", "MS Dhoni", "Kapil Dev"],
        "answer": 1,
      },
      {
        "question": "In which sport is the term ‘love’ used?",
        "options": ["Badminton", "Tennis", "Hockey", "Football"],
        "answer": 1,
      },
      {
        "question": "Which country hosts Wimbledon?",
        "options": ["USA", "France", "Australia", "UK"],
        "answer": 3,
      },
      {
        "question": "How many rings are there in the Olympic symbol?",
        "options": ["4", "5", "6", "7"],
        "answer": 1,
      },
      {
        "question": "Who won the FIFA World Cup 2018?",
        "options": ["Germany", "Brazil", "France", "Argentina"],
        "answer": 2,
      },
      {
        "question": "Which country is known for sumo wrestling?",
        "options": ["China", "Japan", "Korea", "Thailand"],
        "answer": 1,
      },
      {
        "question": "Who won the first ICC T20 World Cup in 2007?",
        "options": ["India", "Pakistan", "Australia", "South Africa"],
        "answer": 0,
      },
      {
        "question": "Which athlete is called ‘Lightning Bolt’?",
        "options": ["Michael Phelps", "Usain Bolt", "Tyson Gay", "Carl Lewis"],
        "answer": 1,
      },
      {
        "question": "Which country has won the most Cricket World Cups?",
        "options": ["India", "Australia", "England", "West Indies"],
        "answer": 1,
      },
      {
        "question": "What is the national sport of Canada?",
        "options": ["Ice Hockey", "Lacrosse", "Cricket", "Baseball"],
        "answer": 1,
      },
      {
        "question": "Who has won the most Grand Slam titles in men’s tennis?",
        "options": ["Federer", "Nadal", "Djokovic", "Sampras"],
        "answer": 2,
      },
      {
        "question": "Which sport uses a shuttlecock?",
        "options": ["Tennis", "Badminton", "Table Tennis", "Squash"],
        "answer": 1,
      },
      {
        "question": "Who is known as 'The Wall' in cricket?",
        "options": ["Rahul Dravid", "Sachin Tendulkar", "Virat Kohli", "Anil Kumble"],
        "answer": 0,
      },
      {
        "question": "In football, how many minutes are played in a standard match?",
        "options": ["60", "80", "90", "100"],
        "answer": 2,
      },

      {
        "question": "In tennis, what is it called when a player wins a game without losing a point?",
        "options": ["Ace", "Love", "Deuce", "Golden Game"],
        "answer": 1,
      },
    ],
    "Geography": [
      {
        "question": "Which is the largest continent by land area?",
        "options": ["Africa", "Asia", "Europe", "Antarctica"],
        "answer": 1,
      },

      {
        "question": "Which is the largest continent in the world?",
        "options": ["Africa", "Asia", "Europe", "Australia"],
        "answer": 1,
      },
      {
        "question": "Which is the longest river in the world?",
        "options": ["Amazon", "Nile", "Ganga", "Yangtze"],
        "answer": 1,
      },
      {
        "question": "Mount Everest lies in which mountain range?",
        "options": ["Andes", "Alps", "Himalayas", "Rockies"],
        "answer": 2,
      },
      {
        "question": "Which is the smallest country in the world?",
        "options": ["Monaco", "Maldives", "Vatican City", "San Marino"],
        "answer": 2,
      },
      {
        "question": "Which is the capital of Australia?",
        "options": ["Sydney", "Melbourne", "Canberra", "Perth"],
        "answer": 2,
      },
      {
        "question": "Which is the largest desert in the world?",
        "options": ["Gobi", "Kalahari", "Sahara", "Antarctica"],
        "answer": 3,
      },
      {
        "question": "Which ocean is the largest?",
        "options": ["Atlantic", "Indian", "Pacific", "Arctic"],
        "answer": 2,
      },
      {
        "question": "Which country is called the Land of the Rising Sun?",
        "options": ["China", "Japan", "Thailand", "Korea"],
        "answer": 1,
      },
      {
        "question": "Which is the capital of Canada?",
        "options": ["Toronto", "Ottawa", "Vancouver", "Montreal"],
        "answer": 1,
      },
      {
        "question": "Which country has the largest population?",
        "options": ["India", "China", "USA", "Russia"],
        "answer": 1,
      },
      {
        "question": "Which is the largest island in the world?",
        "options": ["Greenland", "New Guinea", "Borneo", "Madagascar"],
        "answer": 0,
      },
      {
        "question": "Which is the longest mountain range in the world?",
        "options": ["Himalayas", "Andes", "Rockies", "Alps"],
        "answer": 1,
      },
      {
        "question": "Which river flows through Egypt?",
        "options": ["Amazon", "Nile", "Tigris", "Yangtze"],
        "answer": 1,
      },
      {
        "question": "Which is the deepest ocean trench?",
        "options": ["Tonga Trench", "Mariana Trench", "Java Trench", "Puerto Rico Trench"],
        "answer": 1,
      },
      {
        "question": "Which is the largest country by area?",
        "options": ["USA", "China", "Russia", "Canada"],
        "answer": 2,
      },
      {
        "question": "Which Indian state is known as the ‘Land of Five Rivers’?",
        "options": ["Punjab", "Haryana", "Rajasthan", "Bihar"],
        "answer": 0,
      },
      {
        "question": "Which city is known as the City of Canals?",
        "options": ["Venice", "Amsterdam", "Bangkok", "Bruges"],
        "answer": 0,
      },
      {
        "question": "Which is the hottest desert in the world?",
        "options": ["Thar", "Sahara", "Gobi", "Kalahari"],
        "answer": 1,
      },

      {
        "question": "Which river is the longest in the world?",
        "options": ["Nile", "Amazon", "Yangtze", "Mississippi"],
        "answer": 0,
      },
    ],
    "Movies": [
      {
        "question": "Which movie won the Oscar for Best Picture in 1994?",
        "options": ["Forrest Gump", "Pulp Fiction", "The Shawshank Redemption", "The Lion King"],
        "answer": 0,
      },

      {
        "question": "Which movie won the first ever Oscar for Best Picture?",
        "options": ["Gone with the Wind", "Wings", "Casablanca", "Citizen Kane"],
        "answer": 1,
      },
      {
        "question": "Who played Iron Man in the Marvel movies?",
        "options": ["Chris Evans", "Robert Downey Jr.", "Mark Ruffalo", "Tom Holland"],
        "answer": 1,
      },
      {
        "question": "Which is the highest-grossing film of all time (as of 2023)?",
        "options": ["Avatar", "Titanic", "Avengers: Endgame", "Star Wars"],
        "answer": 0,
      },
      {
        "question": "Who directed the movie 'Jurassic Park'?",
        "options": ["James Cameron", "Steven Spielberg", "George Lucas", "Peter Jackson"],
        "answer": 1,
      },
      {
        "question": "Which movie features the song ‘My Heart Will Go On’?",
        "options": ["Titanic", "Avatar", "The Bodyguard", "Frozen"],
        "answer": 0,
      },
      {
        "question": "Who played the Joker in 'The Dark Knight'?",
        "options": ["Heath Ledger", "Joaquin Phoenix", "Jared Leto", "Jack Nicholson"],
        "answer": 0,
      },
      {
        "question": "Which was the first animated feature film?",
        "options": ["Snow White and the Seven Dwarfs", "Cinderella", "Pinocchio", "Fantasia"],
        "answer": 0,
      },
      {
        "question": "Which Bollywood movie is the highest-grossing of all time (as of 2023)?",
        "options": ["Dangal", "Pathaan", "Baahubali 2", "Jawan"],
        "answer": 3,
      },
      {
        "question": "Which actor is known as ‘King of Bollywood’?",
        "options": ["Amitabh Bachchan", "Salman Khan", "Shah Rukh Khan", "Aamir Khan"],
        "answer": 2,
      },
      {
        "question": "In which movie is the dialogue ‘I’ll be back’?",
        "options": ["Terminator", "Rocky", "Rambo", "Die Hard"],
        "answer": 0,
      },
      {
        "question": "Who directed 'Inception'?",
        "options": ["Christopher Nolan", "James Cameron", "Ridley Scott", "Quentin Tarantino"],
        "answer": 0,
      },
      {
        "question": "Which movie won the Oscar for Best Picture in 2020?",
        "options": ["1917", "Parasite", "Joker", "Ford v Ferrari"],
        "answer": 1,
      },
      {
        "question": "Who played Harry Potter in the movies?",
        "options": ["Elijah Wood", "Daniel Radcliffe", "Rupert Grint", "Tom Felton"],
        "answer": 1,
      },
      {
        "question": "Which Indian movie was nominated for Oscars in 2023?",
        "options": ["RRR", "Gangubai Kathiawadi", "Kantara", "Kashmir Files"],
        "answer": 0,
      },
      {
        "question": "Who played Jack in Titanic?",
        "options": ["Leonardo DiCaprio", "Brad Pitt", "Tom Cruise", "Matt Damon"],
        "answer": 0,
      },
      {
        "question": "Which is the first Indian movie?",
        "options": ["Raja Harishchandra", "Alam Ara", "Mother India", "Sholay"],
        "answer": 0,
      },
      {
        "question": "Which movie series features the character Captain Jack Sparrow?",
        "options": ["Lord of the Rings", "Pirates of the Caribbean", "Harry Potter", "Avengers"],
        "answer": 1,
      },
      {
        "question": "Who is the lead actor in 'KGF' movie?",
        "options": ["Prabhas", "Yash", "Ram Charan", "Allu Arjun"],
        "answer": 1,
      },

      {
        "question": "Who directed the movie 'Jurassic Park' (1993)?",
        "options": ["James Cameron", "Steven Spielberg", "Christopher Nolan", "Martin Scorsese"],
        "answer": 1,
      },
    ],
  };

  // selected subject ke questions getter se le rhe hai
  List<Map<String, Object>> get questions => allQuestions[widget.category] ?? [];

  void checkAnswer(int index) {
    setState(() {
      // selectedAnswers में current question ke liye chuna gya index add krte h
      selectedAnswers.add(index);
      // yadi sahi hai to score bdha do
      if (index == questions[currentIndex]["answer"]) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      // quiz khatm ho gya hai → ResultPage par bhejo
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(
            score: score,
            total: questions.length,
            category: widget.category,
            answers: selectedAnswers,
            questions: questions,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // yadi us  category ke lie koyi question nahi h, to friendly message dikhayein
    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.category),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black,
        ),
        body: const Center(
          child: Text("No questions available for this category."),
        ),
      );
    }

    var q = questions[currentIndex];
    List<String> options = q["options"] as List<String>;
    int correctIndex = q["answer"] as int;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${currentIndex + 1}/${questions.length}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: (currentIndex + 1) / questions.length,
              backgroundColor: Colors.grey.shade300,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade300, blurRadius: 5),
                ],
              ),
              child: Text(
                q["question"] as String,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 20),
            Column(
              children: List.generate(options.length, (i) {
                bool isSelected = selectedAnswers.length > currentIndex &&
                    selectedAnswers[currentIndex] == i;
                bool isCorrect = i == correctIndex;

                return GestureDetector(
                  onTap: selectedAnswers.length > currentIndex
                      ? null
                      : () => checkAnswer(i),
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (isCorrect
                          ? Colors.green.shade100
                          : Colors.red.shade100)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? (isCorrect ? Colors.green : Colors.red)
                            : Colors.grey.shade300,
                      ),
                    ),


                    child: Row(
                      children: [
                        Expanded(child: Text(options[i])),
                        if (isSelected)
                          Icon(
                            isCorrect ? Icons.check : Icons.close,
                            color: isCorrect ? Colors.green : Colors.red,
                          )
                      ],
                    ),
                  ),
                );
              }),
            ),
            const Spacer(),
            if (selectedAnswers.length > currentIndex)
              ElevatedButton(
                onPressed: nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(
                    currentIndex == questions.length - 1 ? "See Result" : "Next Question"),

              ),
          ],
        ),
      ),
    );
  }
}
