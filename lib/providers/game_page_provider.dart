import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:html/parser.dart' show parse;
import 'package:html_unescape/html_unescape.dart';

class GamePageProvider extends ChangeNotifier {
  final Dio _dio = Dio();
  final int _maxQuestions = 10;
  int _score = 0;
  List? questions;
  int _currentQuestionCount = 0;
  final String difficulty;
  BuildContext context;
  GamePageProvider({required this.context, required this.difficulty}) {
    _dio.options.baseUrl = 'https://opentdb.com/api.php';
    getQuestionsFromAPI();
  }

  Future<void> getQuestionsFromAPI() async {
    var _response = await _dio.get('', queryParameters: {
      'amount': _maxQuestions,
      'type': 'boolean',
      'difficulty': difficulty,
    });
    var _data = jsonDecode(_response.toString());
    questions = _data['results'];
    Future.delayed(const Duration(seconds: 1), () {
      notifyListeners();
    });
  }

  String getCurrentQuestionText() {
    var unescape = HtmlUnescape();
    return unescape.convert(questions![_currentQuestionCount]['question']);
  }

  void answerQuestion(String _answer) async {
    bool isCorrect =
        questions![_currentQuestionCount]['correct_answer'] == _answer;
    _currentQuestionCount++;
    if (isCorrect) {
      _score++;
    }
    showDialog(
      context: context,
      builder: (BuildContext _context) {
        return AlertDialog(
          backgroundColor: isCorrect ? Colors.green : Colors.red,
          title: Icon(
            isCorrect ? Icons.check_circle : Icons.cancel_sharp,
            color: Colors.white,
          ),
        );
      },
    );
    await Future.delayed(const Duration(seconds: 1));
    Navigator.pop(context);
    if (_currentQuestionCount == _maxQuestions) {
      endGame();
    } else {
      notifyListeners();
    }
  }

  Future<void> endGame() async {
    showDialog(
        context: context,
        builder: (BuildContext _context) {
          return AlertDialog(
            title: const Text('Game Over!'),
            content: Text('You scored $_score out of $_maxQuestions'),
          );
        });
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pop(context);
    Navigator.pop(context);
  }
}
