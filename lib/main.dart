import 'package:flutter/material.dart';

void main() {
  runApp(const QuizzicalMindsApp());
}

class QuizzicalMindsApp extends StatelessWidget {
  const QuizzicalMindsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quizzical Minds',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const Quiz(),
    );
  }
}

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  final List<Map<String, Object>> _questions = [
    {
      'questionText': 'What is Flutter?',
      'answers': [
        {'text': 'A Programming Language', 'score': 0},
        {'text': 'A UI Toolkit', 'score': 1},
        {'text': 'A Database', 'score': 0},
        {'text': 'An Operating System', 'score': 0},
      ],
    },
    {
      'questionText': 'Which language does Flutter use?',
      'answers': [
        {'text': 'Java', 'score': 0},
        {'text': 'Kotlin', 'score': 0},
        {'text': 'Dart', 'score': 1},
        {'text': 'Swift', 'score': 0},
      ],
    },
    {
      'questionText': 'Who developed Flutter?',
      'answers': [
        {'text': 'Apple', 'score': 0},
        {'text': 'Microsoft', 'score': 0},
        {'text': 'Google', 'score': 1},
        {'text': 'Meta', 'score': 0},
      ],
    },
  ];

  int _questionIndex = 0;
  int _totalScore = 0;

  void _answerQuestion(int score) {
    _totalScore += score;
    setState(() {
      _questionIndex++;
    });
  }

  void _restartQuiz() {
    setState(() {
      _questionIndex = 0;
      _totalScore = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quizzical Minds')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _questionIndex < _questions.length
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _questions[_questionIndex]['questionText'] as String,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ...(_questions[_questionIndex]['answers']
                          as List<Map<String, Object>>)
                      .map((answer) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ElevatedButton(
                        onPressed: () =>
                            _answerQuestion(answer['score'] as int),
                        child: Text(answer['text'] as String),
                      ),
                    );
                  }).toList(),
                ],
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Quiz Completed 🎉\n\nScore: $_totalScore / ${_questions.length}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _restartQuiz,
                      child: const Text('Restart Quiz'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
