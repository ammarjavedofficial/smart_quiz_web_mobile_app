import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../api_configuration/api_http_requests.dart';
import '../models/question_model.dart';
import '../models/quiz_result_model.dart';

class QuizController extends ChangeNotifier {
  final locator = GetIt.instance;

  bool _loading = false;
  bool get loading => _loading;

  List<QuestionModel> _questions = const [];
  List<QuestionModel> get questions => _questions;

  int _index = 0;
  int get index => _index;

  int get total => _questions.length;

  QuestionModel? get current => _questions.isEmpty ? null : _questions[_index];

  double get questionProgress => total == 0 ? 0 : (_index + 1) / total;

  static const int _questionSeconds = 60;

  int _secondsLeft = _questionSeconds;
  int get secondsLeft => _secondsLeft;

  double get timeProgress => _secondsLeft / _questionSeconds;

  Timer? _timer;

  String? _selected;
  String? get selected => _selected;

  bool? _isCorrect;
  bool? get isCorrect => _isCorrect;

  bool _locked = false;
  bool get locked => _locked;

  int _correctCount = 0;
  int get correctCount => _correctCount;

  int _earnedScore = 0;
  int get earnedScore => _earnedScore;

  int _categoryId = 0;
  int get categoryId => _categoryId;

  String _categoryTitle = '';
  String get categoryTitle => _categoryTitle;

  bool _finished = false;
  bool get finished => _finished;

  Future<void> start({
    required int categoryId,
    required String categoryTitle,
  }) async {
    reset();

    _categoryId = categoryId;
    _categoryTitle = categoryTitle;

    _loading = true;
    notifyListeners();

    final uri = 'amount=10&category=$categoryId&difficulty=easy&type=multiple';

    final response = await locator.get<DioClient>().get(uri);

    final data = response.data as Map<String, dynamic>;
    final results = (data['results'] as List).cast<Map<String, dynamic>>();

    _questions = results.map((q) {
      final question = q['question'] as String;
      final correct = q['correct_answer'] as String;
      final incorrect = (q['incorrect_answers'] as List).cast<String>();
      final options = <String>[...incorrect, correct]..shuffle();

      return QuestionModel(
        question: question,
        options: options,
        correctAnswer: correct,
      );
    }).toList();

    _loading = false;
    notifyListeners();

    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsLeft = _questionSeconds;

    _timer = Timer.periodic(const Duration(seconds: 1), (t) async {
      if (_secondsLeft <= 1) {
        t.cancel();
        await _applyAnswer(null);
        return;
      }
      _secondsLeft -= 1;
      notifyListeners();
    });
  }

  Future<void> selectAnswer(String option) async {
    if (_locked || current == null) return;
    await _applyAnswer(option);
  }

Future<void> _applyAnswer(String? option) async {
  if (_locked || current == null) return;

  _locked = true;
  _timer?.cancel();

  _selected = option;

  // Timeout or no selection = incorrect
  if (option == null) {
    _isCorrect = false;
  } else {
    _isCorrect = option == current!.correctAnswer;
  }

  if (_isCorrect == true) {
    _correctCount += 1;
    _earnedScore += 10;
  }

  notifyListeners();

  await Future.delayed(const Duration(seconds: 1));

  if (_index >= total - 1) {
    _finished = true;
    notifyListeners();
    return;
  }

  _index += 1;
  _selected = null;
  _isCorrect = null;
  _locked = false;
  notifyListeners();

  _startTimer();
}


  QuizResultModel buildResult() {
    return QuizResultModel(
      categoryId: _categoryId,
      categoryTitle: _categoryTitle,
      total: total,
      correct: _correctCount,
      earnedScore: _earnedScore,
    );
  }

  void reset() {
    _timer?.cancel();
    _loading = false;
    _questions = const [];
    _index = 0;
    _secondsLeft = _questionSeconds;
    _selected = null;
    _isCorrect = null;
    _locked = false;
    _correctCount = 0;
    _earnedScore = 0;
    _categoryId = 0;
    _categoryTitle = '';
    _finished = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
