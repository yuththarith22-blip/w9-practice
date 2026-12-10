import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum QuizState { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  QuizState _currentState = QuizState.welcome;
  int _currentQuestionIndex = 0;

  void onStartPressed() {
    setState(() {
      _currentState = QuizState.question;
      _currentQuestionIndex = 0;
    });
  }

  void onAnswerSelected(String answer) {
    widget.quizService.setPlayerAnswer(
      widget.quizService.quiz.questions[_currentQuestionIndex].id,
      answer,
    );
    setState(() {
      if (_currentQuestionIndex < widget.quizService.quiz.questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _currentState = QuizState.result;
      }
    });
  }

  void onReStartPressed() {
    setState(() {
      _currentState = QuizState.welcome;
      _currentQuestionIndex = 0;
    });
    widget.quizService.reset();
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen;

    switch (_currentState) {
      case QuizState.welcome:
        activeScreen = WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );
        break;
      case QuizState.question:
        activeScreen = QuestionScreen(
          onAnswerSelected: onAnswerSelected,
          question: widget.quizService.quiz.questions[_currentQuestionIndex],
        );
        break;
      case QuizState.result:
        activeScreen = ResultScreen(
          onReStartPressed: onReStartPressed,
          score: widget.quizService.score,
          total: widget.quizService.quiz.questions.length,
        );
        break;
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(child: activeScreen),
      ),
    );
  }
}