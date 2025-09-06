/*import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';
import 'package:quiz/question_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.chosenAnswers});

  final List<String> chosenAnswers;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      // loop body
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chosenAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions =
        summaryData.where((data) {
          return data['user_answer'] == data['correct_answer'];
        }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
            ),
            const SizedBox(height: 30),
            QuestionSummary(summaryData),
            const SizedBox(height: 30),

            TextButton(onPressed: () {}, child: const Text('Restart quiz!')),
          ],
        ),
      ),
    );
  }
}*/

/*import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';
import 'package:quiz/question_summary.dart';

class ResultsScreen extends StatelessWidget {
  // NEW: Add onRestart to the constructor
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart, // Declare the new required parameter
  });

  final List<String> chosenAnswers;
  final void Function() onRestart; // Declare the type of the new parameter

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer':
            questions[i].answers[0], // Assuming answers[0] is the correct one
        'user_answer': chosenAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions =
        summaryData.where((data) {
          return data['user_answer'] == data['correct_answer'];
        }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
              textAlign: TextAlign.center, // Optional: for better text wrapping
              style: const TextStyle(
                // Optional: for better visibility
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            QuestionSummary(summaryData),
            const SizedBox(height: 30),

            // NEW: Use onRestart in the onPressed callback
            TextButton.icon(
              // Changed to TextButton.icon for a nicer button
              onPressed:
                  onRestart, // This will now call the restartQuiz method in Quiz
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              icon: const Icon(Icons.refresh), // Add a refresh icon
              label: const Text('Restart Quiz!'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';
import 'package:quiz/question_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart, // Make sure onRestart is passed here
  });

  final List<String> chosenAnswers;
  final void Function() onRestart; // Declare the function type

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer':
            questions[i].answers[0], // Assumes first answer is correct
        'user_answer': chosenAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions =
        summaryData.where((data) {
          return data['user_answer'] == data['correct_answer'];
        }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Styled Result Text
            Text(
              'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                // Added styling for better readability
                color: Colors.white,
                fontSize: 24, // Increased font size
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            // Assuming QuestionSummary displays properly.
            // You might want to style QuestionSummary's internal text as well.
            QuestionSummary(summaryData),
            const SizedBox(height: 30),

            // Styled Restart Button
            TextButton.icon(
              onPressed:
                  onRestart, // This will now call the restartQuiz method in Quiz
              style: TextButton.styleFrom(
                foregroundColor: Colors.white, // Text color
                backgroundColor: const Color.fromARGB(
                  255,
                  60,
                  10,
                  140,
                ), // Background color for the button
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(
                Icons.refresh,
                color: Colors.white,
              ), // Icon with color
              label: const Text(
                'Restart Quiz!',
                style: TextStyle(
                  fontSize: 18,
                ), // Text size for the button label
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:quiz/data/questions.dart';
// If you were previously using question_summary.dart, you might no longer need this import
// import 'package:quiz/question_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final void Function() onRestart;

  // This method now uses .elementAt(i) and .first for clarity and safety
  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions.elementAt(i).text,
        // IMPORTANT: This assumes the first element in 'answers' list is always the correct one.
        'correct_answer': questions.elementAt(i).answers.first,
        'user_answer': chosenAnswers.elementAt(i),
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions =
        summaryData
            .where((data) => data['user_answer'] == data['correct_answer'])
            .length;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        // Added for scrollability if there are many questions
        child: Container(
          margin: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment
                    .center, // This might need adjustment based on content height
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20, // Adjusted font size for a cleaner look
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              // --- Custom Question Summary Display ---
              ...summaryData.map((data) {
                final isCorrect = data['user_answer'] == data['correct_answer'];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    // Background color based on correctness
                    color:
                        isCorrect
                            ? Colors.green.withOpacity(
                              0.1,
                            ) // Light green for correct
                            : Colors.red.withOpacity(
                              0.1,
                            ), // Light red for incorrect
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color:
                          isCorrect ? Colors.green : Colors.red, // Border color
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // Circled question number
                          CircleAvatar(
                            backgroundColor:
                                Colors.grey.shade800, // Dark circle
                            radius: 12,
                            child: Text(
                              '${(data['question_index'] as int) + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Question Text
                          Expanded(
                            child: Text(
                              data['question'] as String,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // User's Answer
                      Text(
                        'Your answer: ${data['user_answer'] as String}',
                        style: TextStyle(
                          color:
                              isCorrect
                                  ? Colors.greenAccent
                                  : Colors
                                      .redAccent, // Color based on correctness
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      // Correct Answer
                      Text(
                        'Correct answer: ${data['correct_answer'] as String}',
                        style: const TextStyle(
                          color:
                              Colors
                                  .greenAccent, // Always green for correct answer
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 30),
              // --- Restart Button ---
              Center(
                child: TextButton.icon(
                  onPressed: onRestart,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(
                      255,
                      60,
                      10,
                      140,
                    ), // Darker button background
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text(
                    'Restart Quiz!',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import GoogleFonts
import 'package:quiz/data/questions.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final void Function() onRestart;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions.elementAt(i).text,
        'correct_answer': questions.elementAt(i).answers.first,
        'user_answer': chosenAnswers.elementAt(i),
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions =
        summaryData
            .where((data) => data['user_answer'] == data['correct_answer'])
            .length;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  // Applied Lato font
                  color: const Color.fromARGB(
                    255,
                    237,
                    223,
                    252,
                  ), // Lighter color for main text
                  fontSize: 24, // Slightly larger for prominence
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              // --- Custom Question Summary Display ---
              ...summaryData.map((data) {
                final isCorrect = data['user_answer'] == data['correct_answer'];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    // Subtle background matching the theme, not red/green
                    color: const Color.fromARGB(
                      255,
                      33,
                      1,
                      95,
                    ).withOpacity(0.8), // Similar to AnswerButton background
                    borderRadius: BorderRadius.circular(
                      10,
                    ), // Slightly more rounded
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start, // Align icon and text at start
                        children: [
                          // Circled question number (styled for cohesion)
                          Container(
                            width: 30, // Fixed width for circle
                            height: 30, // Fixed height for circle
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color:
                                  isCorrect
                                      ? const Color.fromARGB(
                                        255,
                                        100,
                                        255,
                                        100,
                                      ) // Brighter green for correct
                                      : const Color.fromARGB(
                                        255,
                                        255,
                                        100,
                                        100,
                                      ), // Brighter red for incorrect
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${(data['question_index'] as int) + 1}',
                              style: const TextStyle(
                                color:
                                    Colors
                                        .black, // Black text on colored circle
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(width: 15), // Increased spacing
                          // Question Text (using Lato font)
                          Expanded(
                            child: Text(
                              data['question'] as String,
                              style: GoogleFonts.lato(
                                // Applied Lato font
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // User's Answer (styled to indicate correctness)
                      Text(
                        'Your answer: ${data['user_answer'] as String}',
                        style: GoogleFonts.lato(
                          // Applied Lato font
                          color:
                              isCorrect
                                  ? Colors.greenAccent
                                  : Colors
                                      .redAccent, // Green for correct, red for incorrect
                          fontStyle: FontStyle.italic,
                          fontSize: 14,
                        ),
                      ),
                      // Correct Answer (always green)
                      Text(
                        'Correct answer: ${data['correct_answer'] as String}',
                        style: GoogleFonts.lato(
                          // Applied Lato font
                          color: const Color.fromARGB(
                            255,
                            145,
                            222,
                            255,
                          ), // A different shade for correct answer
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(), // Add .toList() here
              const SizedBox(height: 30),
              // --- Restart Button ---
              Center(
                child: TextButton.icon(
                  onPressed: onRestart,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(
                      255,
                      33,
                      1,
                      95,
                    ), // Matches AnswerButton background
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ), // Larger padding
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ), // More rounded, like AnswerButton
                    textStyle: GoogleFonts.lato(
                      fontSize: 18,
                    ), // Lato font for button text
                  ),
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text('Restart Quiz!'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:quiz/data/questions.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final void Function() onRestart;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions.elementAt(i).text,
        'correct_answer': questions.elementAt(i).answers.first,
        'user_answer': chosenAnswers.elementAt(i),
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions =
        summaryData
            .where((data) => data['user_answer'] == data['correct_answer'])
            .length;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  color: const Color.fromARGB(255, 237, 223, 252),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              // --- Custom Question Summary Display ---
              ...summaryData.map((data) {
                final isCorrect = data['user_answer'] == data['correct_answer'];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(
                      255,
                      33,
                      1,
                      95,
                    ).withOpacity(0.8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color:
                                  isCorrect
                                      ? const Color.fromARGB(255, 100, 255, 100)
                                      : const Color.fromARGB(
                                        255,
                                        255,
                                        100,
                                        100,
                                      ),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${(data['question_index'] as int) + 1}',
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              data['question'] as String,
                              style: GoogleFonts.lato(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // User's Answer with conditional background
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isCorrect
                                  ? Colors.green.withOpacity(
                                    0.3,
                                  ) // Subtle green for correct user answer
                                  : Colors.red.withOpacity(
                                    0.3,
                                  ), // Subtle red for incorrect user answer
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          'Your answer: ${data['user_answer'] as String}',
                          style: GoogleFonts.lato(
                            color: Colors.white, // Keep text white for contrast
                            fontStyle: FontStyle.italic,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ), // Small spacing between answers
                      // Correct Answer with consistent green background
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(
                            0.3,
                          ), // Consistent subtle green for correct answer
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          'Correct answer: ${data['correct_answer'] as String}',
                          style: GoogleFonts.lato(
                            color: Colors.white, // Keep text white for contrast
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              const SizedBox(height: 30),
              // --- Restart Button ---
              Center(
                child: TextButton.icon(
                  onPressed: onRestart,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(255, 33, 1, 95),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    textStyle: GoogleFonts.lato(fontSize: 18),
                  ),
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text('Restart Quiz!'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:quiz/data/questions.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final void Function() onRestart;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions.elementAt(i).text,
        'correct_answer': questions.elementAt(i).answers.first,
        'user_answer': chosenAnswers.elementAt(i),
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions =
        summaryData
            .where((data) => data['user_answer'] == data['correct_answer'])
            .length;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  color: const Color.fromARGB(255, 237, 223, 252),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              // --- Custom Question Summary Display ---
              ...summaryData.map((data) {
                final isCorrect = data['user_answer'] == data['correct_answer'];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(
                      255,
                      33,
                      1,
                      95,
                    ).withOpacity(0.8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color:
                                  isCorrect
                                      ? const Color.fromARGB(255, 14, 199, 14)
                                      : const Color.fromARGB(255, 190, 22, 10),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${(data['question_index'] as int) + 1}',
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Text(
                              data['question'] as String,
                              style: GoogleFonts.lato(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // User's Answer with conditional background
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isCorrect
                                  ? const Color.fromARGB(
                                    255,
                                    3,
                                    248,
                                    56,
                                  ).withOpacity(
                                    0.6,
                                  ) // Adjusted: Lighter green for correct user answer
                                  : const Color.fromARGB(
                                    255,
                                    255,
                                    2,
                                    2,
                                  ).withOpacity(
                                    0.5,
                                  ), // Adjusted: Lighter red for incorrect user answer
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          'Your answer: ${data['user_answer'] as String}',
                          style: GoogleFonts.lato(
                            color: Colors.white,
                            fontStyle: FontStyle.italic,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),

                      // Correct Answer with consistent green background
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(
                            255,
                            1,
                            119,
                            1,
                          ).withOpacity(
                            0.4,
                          ), // Adjusted: Consistent subtle green for correct answer
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          'Correct answer: ${data['correct_answer'] as String}',
                          style: GoogleFonts.lato(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              const SizedBox(height: 30),
              // --- Restart Button ---
              Center(
                child: TextButton.icon(
                  onPressed: onRestart,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color.fromARGB(255, 33, 1, 95),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    textStyle: GoogleFonts.lato(fontSize: 18),
                  ),
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text('Restart Quiz!'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
