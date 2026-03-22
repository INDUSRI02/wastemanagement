import 'package:flutter/material.dart';
import 'dart:math';

class QuizInfoPage extends StatefulWidget {
  @override
  _QuizInfoPageState createState() => _QuizInfoPageState();
}

class _QuizInfoPageState extends State<QuizInfoPage> {
  int currentQuestion = 0;
  int score = 0;
  late List<Map<String, Object>> quizQuestions;

  final List<Map<String, Object>> allQuestions = [
    {
      'question': 'Which waste is biodegradable?',
      'answers': [
        {'text': 'Plastic bottle', 'score': 0},
        {'text': 'Banana peel', 'score': 1},
        {'text': 'Aluminium can', 'score': 0},
      ]
    },
    {
      'question': 'What is the best way to dispose of e-waste?',
      'answers': [
        {'text': 'Burn it', 'score': 0},
        {'text': 'Recycle at e-waste center', 'score': 1},
        {'text': 'Throw in garbage', 'score': 0},
      ]
    },
    {
      'question': 'Which bin is for dry waste?',
      'answers': [
        {'text': 'Blue bin', 'score': 1},
        {'text': 'Green bin', 'score': 0},
        {'text': 'Red bin', 'score': 0},
      ]
    },
    {
      'question': 'Which waste should go in a green bin?',
      'answers': [
        {'text': 'Food scraps', 'score': 1},
        {'text': 'Glass bottle', 'score': 0},
        {'text': 'Plastic cover', 'score': 0},
      ]
    },
    {
      'question': 'What is composting?',
      'answers': [
        {'text': 'Burning waste', 'score': 0},
        {'text': 'Natural decomposition of organic waste', 'score': 1},
        {'text': 'Burying plastic waste', 'score': 0},
      ]
    },
    {
      'question': 'Which waste is recyclable?',
      'answers': [
        {'text': 'Newspaper', 'score': 1},
        {'text': 'Leftover food', 'score': 0},
        {'text': 'Garden leaves', 'score': 0},
      ]
    },
    {
      'question': 'How should medical waste be disposed of?',
      'answers': [
        {'text': 'In yellow bin', 'score': 1},
        {'text': 'In green bin', 'score': 0},
        {'text': 'With household waste', 'score': 0},
      ]
    },
    {
      'question': 'Which of these reduces plastic usage?',
      'answers': [
        {'text': 'Reusable bags', 'score': 1},
        {'text': 'Disposable cups', 'score': 0},
        {'text': 'Plastic straws', 'score': 0},
      ]
    },
    {
      'question': 'Why is waste segregation important?',
      'answers': [
        {'text': 'To keep bins clean', 'score': 0},
        {'text': 'For recycling and reducing pollution', 'score': 1},
        {'text': 'To fill more landfills', 'score': 0},
      ]
    },
    {
      'question': 'What is the symbol for recycling?',
      'answers': [
        {'text': 'Three arrows in a loop', 'score': 1},
        {'text': 'A green leaf', 'score': 0},
        {'text': 'A trash can', 'score': 0},
      ]
    },
  ];

  @override
  void initState() {
    super.initState();
    quizQuestions = List.from(allQuestions)..shuffle(Random());
  }

  void answerQuestion(int scoreValue) {
    score += scoreValue;
    setState(() {
      currentQuestion++;
    });
  }

  void resetQuiz() {
    setState(() {
      score = 0;
      currentQuestion = 0;
      quizQuestions = List.from(allQuestions)..shuffle(Random());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quizzes & Info")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: currentQuestion < quizQuestions.length
            ? Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Q${currentQuestion + 1}: ${quizQuestions[currentQuestion]['question']}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ...(quizQuestions[currentQuestion]['answers']
            as List<Map<String, Object>>)
                .map((answer) {
              return Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 5),
                child: ElevatedButton(
                  onPressed: () =>
                      answerQuestion(answer['score'] as int),
                  child: Text(answer['text'] as String),
                ),
              );
            }).toList()
          ],
        )
            : SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("🎉 You scored $score/${quizQuestions.length}!",
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: resetQuiz,
                child: Text("Restart Quiz"),
              ),
              SizedBox(height: 30),
              Text("♻️ Did you know?",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text(
                  "Wet waste should be composted, and dry waste recycled whenever possible.\n"
                      "E-waste should be sent to specialized recycling centers.\n"
                      "Reducing single-use plastics greatly helps the environment."),
            ],
          ),
        ),
      ),
    );
  }
}
