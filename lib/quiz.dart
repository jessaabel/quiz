/*import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';

import 'package:quiz/start_screen.dart';
import 'package:quiz/question_screen.dart';
import 'package:quiz/results_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        // selectedAnswers = [];
        activeScreen = 'results-screen';
      });
    }
  }

  @override
  Widget build(context) {
    Widget screenWidget = StartScreen(switchScreen);

    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
    }

    if (activeScreen == 'results-screen') {
      screenWidget = ResultsScreen(chosenAnswers: selectedAnswers);
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 50, 4, 129),
                Color.fromARGB(255, 50, 4, 129),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';

import 'package:quiz/start_screen.dart';
import 'package:quiz/question_screen.dart';
import 'package:quiz/results_screen.dart'; // Make sure this import is present

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers =
      []; // Changed to non-final to allow re-assignment
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  // NEW: Add this method to handle restarting the quiz
  void restartQuiz() {
    setState(() {
      selectedAnswers = []; // Clear all previously chosen answers
      activeScreen =
          'questions-screen'; // Go back to the questions screen (or 'start-screen' if you prefer to show the initial welcome)
    });
  }

  @override
  Widget build(context) {
    Widget screenWidget = StartScreen(switchScreen); // Default to StartScreen

    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
    }

    if (activeScreen == 'results-screen') {
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        onRestart: restartQuiz, // Pass the new restartQuiz function
      );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 50, 4, 129),
                Color.fromARGB(255, 50, 4, 129),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}*/

// quiz.dart
import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';

import 'package:quiz/start_screen.dart';
import 'package:quiz/question_screen.dart';
import 'package:quiz/results_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var activeScreen = 'start-screen';
  // >>> NEW: Manage the current question index here in the main Quiz state
  var currentQuestionIndex = 0; // Starts at 0 for the first question

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    // Increment the question index first
    // This happens before checking if the quiz is finished
    // Ensure we don't go out of bounds if it's the last question
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++; // Increment the index here
      });
    }

    // Now check if all questions are answered
    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers = [];
      currentQuestionIndex = 0; // Reset index when restarting
      activeScreen = 'questions-screen'; // Go back to the first question
    });
  }

  @override
  Widget build(context) {
    Widget screenWidget;

    if (activeScreen == 'start-screen') {
      screenWidget = StartScreen(switchScreen);
    } else if (activeScreen == 'questions-screen') {
      // >>> Pass the currentQuestionIndex to QuestionsScreen
      screenWidget = QuestionsScreen(
        onSelectAnswer: chooseAnswer,
        questionIndex: currentQuestionIndex, // Pass the index
      );
    } else {
      // activeScreen == 'results-screen'
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        onRestart: restartQuiz,
      );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 50, 4, 129),
                Color.fromARGB(255, 50, 4, 129),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
