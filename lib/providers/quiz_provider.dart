import 'package:flutter/foundation.dart';

import '../models/question.dart';

class QuizProvider extends ChangeNotifier {
  final List<Question> _questions = const [
    Question(
      prompt: 'Which language is used to build Flutter apps?',
      options: ['Kotlin', 'Swift', 'Dart', 'JavaScript'],
      correctIndex: 2,
    ),
    Question(
      prompt: 'Which widget is immutable in Flutter?',
      options: ['StatefulWidget', 'StatelessWidget', 'InheritedModel', 'LayoutBuilder'],
      correctIndex: 1,
    ),
    Question(
      prompt: 'Which state management are we using here?',
      options: ['Bloc', 'Riverpod', 'Provider', 'GetX'],
      correctIndex: 2,
    ),
  ];

  String _playerName = '';
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedIndex; // for current question
  bool _isCompleted = false;

  List<Question> get questions => _questions;
  String get playerName => _playerName;
  int get currentIndex => _currentIndex;
  int get score => _score;
  int? get selectedIndex => _selectedIndex;
  bool get isCompleted => _isCompleted;

  Question get currentQuestion => _questions[_currentIndex];

  void setPlayerName(String name) {
    _playerName = name.trim();
    notifyListeners();
  }

  void selectAnswer(int index) {
    if (_selectedIndex != null) return; // already answered
    _selectedIndex = index;
    if (index == currentQuestion.correctIndex) {
      _score += 1;
    }
    notifyListeners();
  }

  void nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      _currentIndex += 1;
      _selectedIndex = null;
    } else {
      _isCompleted = true;
    }
    notifyListeners();
  }

  void restart() {
    _currentIndex = 0;
    _score = 0;
    _selectedIndex = null;
    _isCompleted = false;
    notifyListeners();
  }
}


