import 'package:flutter/material.dart';
import './result.dart';
import './quiz.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  final _questions = const [
    {
      'questionText':
          '1. Perintah SQL mana yang digunakan untuk menampilkan seluruh data dari tabel?',
      'answers': [
        {'text': 'SHOW ALL FROM table', 'score': 0},
        {'text': 'GET * FROM table', 'score': 0},
        {'text': 'SELECT * FROM table', 'score': 20},
        {'text': 'DISPLAY table', 'score': 0},
      ],
    },
    {
      'questionText':
          '2. Perintah SQL untuk menambah data baru ke dalam tabel adalah?',
      'answers': [
        {'text': 'ADD INTO table', 'score': 0},
        {'text': 'INSERT INTO table', 'score': 20},
        {'text': 'UPDATE table', 'score': 0},
        {'text': 'INPUT INTO table', 'score': 0},
      ],
    },
    {
      'questionText':
          '3. Kata kunci SQL untuk mengurutkan data secara ascending adalah?',
      'answers': [
        {'text': 'ORDER BY ASC', 'score': 20},
        {'text': 'SORT ASC', 'score': 0},
        {'text': 'GROUP BY ASC', 'score': 0},
        {'text': 'ARRANGE ASC', 'score': 0},
      ],
    },
    {
      'questionText': 'Q4. Perintah untuk menghapus data dalam tabel adalah?',
      'answers': [
        {'text': 'DELETE FROM table', 'score': 20},
        {'text': 'DROP table', 'score': 0},
        {'text': 'REMOVE table', 'score': 0},
        {'text': 'CLEAR table', 'score': 0},
      ],
    },
    {
      'questionText':
          '5. Fungsi SQL yang digunakan untuk menghitung jumlah baris adalah?',
      'answers': [
        {'text': 'SUM()', 'score': 0},
        {'text': 'COUNT()', 'score': 20},
        {'text': 'TOTAL()', 'score': 0},
        {'text': 'ROWS()', 'score': 0},
      ],
    },
  ];

  var _questionIndex = 0;
  var _totalScore = 0;

  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _totalScore = 0;
    });
  }

  void _answerQuestion(int score) {
    if (_questionIndex < _questions.length) {
      setState(() {
        _totalScore += score;
        _questionIndex = _questionIndex + 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Mengaktifkan Material 3 dan mendefinisikan warna tema
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        scaffoldBackgroundColor:
            Colors.grey[100], // Latar belakang abu-abu muda
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Kuis SQL'),
          centerTitle: true,
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: _questionIndex < _questions.length
              ? Quiz(
                  answerQuestion: _answerQuestion,
                  questionIndex: _questionIndex,
                  questions: _questions,
                )
              : Result(_totalScore, _resetQuiz),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
