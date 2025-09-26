import 'dart:async';
import 'package:flutter/material.dart';
import 'package:notesmedia/features/jee/models/question_model.dart';

enum QuestionStatus {
  notVisited,
  notAnswered,
  answered,
  marked,
  markedAndAnswered,
}

class TestProvider extends ChangeNotifier {
  final List<Question> questions;
  final int durationMinutes;

  int currentQuestionIndex = 0;
  late List<dynamic> userAnswers;
  late List<QuestionStatus> questionStatuses;
  int timeLeft;
  Timer? _timer;
  bool isTestSubmitted = false;

  TestProvider({required this.questions, required this.durationMinutes})
      : timeLeft = durationMinutes * 60 {
    userAnswers = List<dynamic>.filled(questions.length, null);
    questionStatuses =
    List<QuestionStatus>.filled(questions.length, QuestionStatus.notVisited);
    _startTimer();
    _updateStatus(0, QuestionStatus.notAnswered);
  }

  Question get currentQuestion => questions[currentQuestionIndex];

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        timeLeft--;
        notifyListeners();
      } else {
        submitTest();
        timer.cancel();
      }
    });
  }

  void _updateStatus(int index, QuestionStatus status) {
    if (questionStatuses[index] != QuestionStatus.answered &&
        questionStatuses[index] != QuestionStatus.markedAndAnswered) {
      questionStatuses[index] = status;
    }
    notifyListeners();
  }

  void saveAnswer(dynamic answer) {
    userAnswers[currentQuestionIndex] = answer;
    if (questionStatuses[currentQuestionIndex] == QuestionStatus.marked) {
      questionStatuses[currentQuestionIndex] = QuestionStatus.markedAndAnswered;
    } else {
      questionStatuses[currentQuestionIndex] = QuestionStatus.answered;
    }
    notifyListeners();
  }

  void clearResponse() {
    userAnswers[currentQuestionIndex] = null;
    if (questionStatuses[currentQuestionIndex] == QuestionStatus.markedAndAnswered) {
      questionStatuses[currentQuestionIndex] = QuestionStatus.marked;
    } else {
      questionStatuses[currentQuestionIndex] = QuestionStatus.notAnswered;
    }
    notifyListeners();
  }

  void markForReviewAndNext() {
    final currentStatus = questionStatuses[currentQuestionIndex];
    if (currentStatus == QuestionStatus.answered) {
      questionStatuses[currentQuestionIndex] = QuestionStatus.markedAndAnswered;
    } else {
      questionStatuses[currentQuestionIndex] = QuestionStatus.marked;
    }
    nextQuestion();
  }

  void goToQuestion(int index) {
    if (index >= 0 && index < questions.length) {
      currentQuestionIndex = index;
      if (questionStatuses[index] == QuestionStatus.notVisited) {
        _updateStatus(index, QuestionStatus.notAnswered);
      }
      notifyListeners();
    }
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      goToQuestion(currentQuestionIndex + 1);
    }
  }

  void prevQuestion() {
    if (currentQuestionIndex > 0) {
      goToQuestion(currentQuestionIndex - 1);
    }
  }

  void submitTest() {
    _timer?.cancel();
    isTestSubmitted = true;
    notifyListeners();
  }

  Map<String, int> getResults() {
    int answered = 0;
    int notAnswered = 0;
    int marked = 0;

    for (var status in questionStatuses) {
      switch (status) {
        case QuestionStatus.answered:
        case QuestionStatus.markedAndAnswered:
          answered++;
          break;
        case QuestionStatus.notAnswered:
          notAnswered++;
          break;
        case QuestionStatus.marked:
          marked++;
          notAnswered++;
          break;
        case QuestionStatus.notVisited:
          notAnswered++;
          break;
      }
    }
    return {
      'total': questions.length,
      'answered': answered,
      'notAnswered': notAnswered,
      'marked': marked,
    };
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

